data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 5
  upper   = false
  special = false
  numeric = true
}

locals {
  normalized_prefix       = replace(lower(trimspace(var.prefix)), "/[^0-9a-z-]/", "-")
  normalized_environment  = replace(lower(trimspace(var.environment)), "/[^0-9a-z-]/", "-")
  normalized_student_name = replace(lower(trimspace(var.student_name)), "/[^0-9a-z-]/", "-")

  name_prefix = join("-", compact([
    local.normalized_prefix,
    local.normalized_environment,
    local.normalized_student_name
  ]))

  resource_group_name = coalesce(var.resource_group_name, "rg-${local.name_prefix}")
  vnet_name           = "vnet-${local.name_prefix}"
  subnet_name         = "snet-development"
  nsg_name            = "nsg-${local.name_prefix}"
  pip_name            = "pip-${local.name_prefix}"
  nic_name            = "nic-${local.name_prefix}"
  vm_name             = "vm-${local.name_prefix}"
  plan_name           = "plan-${local.name_prefix}"
  key_vault_name      = substr(lower(replace("kv${var.prefix}${var.environment}${var.student_name}${random_string.suffix.result}", "/[^0-9a-z]/", "")), 0, 24)
  storage_name        = substr(lower(replace("st${var.prefix}${var.environment}${var.student_name}${random_string.suffix.result}", "/[^0-9a-z]/", "")), 0, 24)
  function_app_name   = coalesce(var.function_app_name, substr(lower(replace("func${var.prefix}${var.environment}${var.student_name}${random_string.suffix.result}", "/[^0-9a-z-]/", "")), 0, 60))

  common_tags = merge(
    {
      environment = var.environment
      owner       = var.student_name
      managed_by  = "terraform"
      purpose     = "training"
      project     = "azure-training-lab"
      workload    = "training-lab"
    },
    var.tags
  )
}

check "vm_requires_ssh_key" {
  assert {
    condition     = !var.vm_enabled || try(length(trimspace(var.vm_admin_ssh_public_key)) > 0, false)
    error_message = "If vm_enabled is true, vm_admin_ssh_public_key must contain a valid SSH public key."
  }
}

check "vm_public_access_requires_cidrs" {
  assert {
    condition     = !var.vm_public_access_enabled || length(var.allowed_management_cidrs) > 0
    error_message = "If vm_public_access_enabled is true, allowed_management_cidrs must include at least one CIDR range."
  }
}

resource "azurerm_resource_group" "lab" {
  name     = local.resource_group_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_virtual_network" "lab" {
  name                = local.vnet_name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  address_space       = var.address_space
  tags                = local.common_tags
}

resource "azurerm_subnet" "core" {
  name                 = local.subnet_name
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.lab.name
  address_prefixes     = var.subnet_address_prefixes
}

resource "azurerm_network_security_group" "lab" {
  name                = local.nsg_name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  tags                = local.common_tags
}

resource "azurerm_network_security_rule" "ssh" {
  count = var.vm_enabled && var.vm_public_access_enabled && length(var.allowed_management_cidrs) > 0 ? 1 : 0

  name                        = "allow-ssh"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefixes     = var.allowed_management_cidrs
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.lab.name
  network_security_group_name = azurerm_network_security_group.lab.name
}

resource "azurerm_subnet_network_security_group_association" "core" {
  subnet_id                 = azurerm_subnet.core.id
  network_security_group_id = azurerm_network_security_group.lab.id
}

resource "azurerm_public_ip" "vm" {
  count = var.vm_enabled && var.vm_public_access_enabled ? 1 : 0

  name                = local.pip_name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.common_tags
}

resource "azurerm_network_interface" "vm" {
  count = var.vm_enabled ? 1 : 0

  name                = local.nic_name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  tags                = local.common_tags

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.core.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.vm_public_access_enabled ? azurerm_public_ip.vm[0].id : null
  }
}

resource "azurerm_linux_virtual_machine" "dev" {
  count = var.vm_enabled ? 1 : 0

  name                = local.vm_name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  size                = var.vm_size
  admin_username      = var.vm_admin_username
  network_interface_ids = [
    azurerm_network_interface.vm[0].id
  ]
  disable_password_authentication = true
  tags                            = local.common_tags

  admin_ssh_key {
    username   = var.vm_admin_username
    public_key = var.vm_admin_ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

resource "azurerm_storage_account" "lab" {
  name                            = local.storage_name
  resource_group_name             = azurerm_resource_group.lab.name
  location                        = azurerm_resource_group.lab.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  public_network_access_enabled   = true
  allow_nested_items_to_be_public = false
  min_tls_version                 = "TLS1_2"
  tags                            = local.common_tags
}

resource "azurerm_storage_container" "lab" {
  name                  = var.storage_container_name
  storage_account_id    = azurerm_storage_account.lab.id
  container_access_type = "private"
}

resource "azurerm_key_vault" "lab" {
  name                       = local.key_vault_name
  location                   = azurerm_resource_group.lab.location
  resource_group_name        = azurerm_resource_group.lab.name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
  rbac_authorization_enabled = true
  tags                       = local.common_tags
}

resource "azurerm_service_plan" "functions" {
  name                = local.plan_name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  os_type             = "Linux"
  sku_name            = "Y1"
  tags                = local.common_tags
}

resource "azurerm_linux_function_app" "lab" {
  name                                           = local.function_app_name
  location                                       = azurerm_resource_group.lab.location
  resource_group_name                            = azurerm_resource_group.lab.name
  service_plan_id                                = azurerm_service_plan.functions.id
  storage_account_name                           = azurerm_storage_account.lab.name
  storage_account_access_key                     = azurerm_storage_account.lab.primary_access_key
  ftp_publish_basic_authentication_enabled       = false
  https_only                                     = true
  public_network_access_enabled                  = true
  webdeploy_publish_basic_authentication_enabled = false
  tags                                           = local.common_tags

  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on = false

    application_stack {
      python_version = "3.11"
    }
  }

  app_settings = {
    "AzureWebJobsStorage"         = azurerm_storage_account.lab.primary_connection_string
    "FUNCTIONS_EXTENSION_VERSION" = "~4"
    "FUNCTIONS_WORKER_RUNTIME"    = "python"
    "WEBSITE_RUN_FROM_PACKAGE"    = "1"
  }

  lifecycle {
    ignore_changes = [
      app_settings["AzureWebJobsStorage"],
      app_settings["FUNCTIONS_EXTENSION_VERSION"],
    ]
  }
}

resource "azurerm_role_assignment" "function_key_vault_secrets_user" {
  scope                = azurerm_key_vault.lab.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_function_app.lab.identity[0].principal_id
}

resource "azurerm_role_assignment" "function_storage_blob_contributor" {
  scope                = azurerm_storage_account.lab.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_linux_function_app.lab.identity[0].principal_id
}

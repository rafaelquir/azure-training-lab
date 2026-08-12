output "resource_group_name" {
  description = "Resource group created for the lab."
  value       = azurerm_resource_group.lab.name
}

output "location" {
  description = "Azure region used for the deployment."
  value       = azurerm_resource_group.lab.location
}

output "virtual_network_name" {
  description = "Virtual network name."
  value       = azurerm_virtual_network.lab.name
}

output "subnet_name" {
  description = "Main subnet name."
  value       = azurerm_subnet.core.name
}

output "subnet_id" {
  description = "Main subnet ID."
  value       = azurerm_subnet.core.id
}

output "network_security_group_name" {
  description = "Network Security Group protecting the subnet."
  value       = azurerm_network_security_group.lab.name
}

output "storage_account_name" {
  description = "Storage account name for lab exercises and Functions."
  value       = azurerm_storage_account.lab.name
}

output "storage_container_name" {
  description = "Blob container created for storage practice."
  value       = azurerm_storage_container.lab.name
}

output "key_vault_name" {
  description = "Azure Key Vault name."
  value       = azurerm_key_vault.lab.name
}

output "function_app_name" {
  description = "Linux Function App name."
  value       = azurerm_linux_function_app.lab.name
}

output "function_app_default_hostname" {
  description = "Default hostname of the Function App."
  value       = azurerm_linux_function_app.lab.default_hostname
}

output "function_app_principal_id" {
  description = "Managed identity principal ID of the Function App."
  value       = azurerm_linux_function_app.lab.identity[0].principal_id
}

output "vm_name" {
  description = "Development VM name when enabled."
  value       = var.vm_enabled ? azurerm_linux_virtual_machine.dev[0].name : null
}

output "vm_public_ip_address" {
  description = "Public IP address of the development VM when public access is enabled."
  value       = var.vm_enabled && var.vm_public_access_enabled ? azurerm_public_ip.vm[0].ip_address : null
}

output "student_label" {
  description = "Student or owner label used in naming."
  value       = var.student_name
}

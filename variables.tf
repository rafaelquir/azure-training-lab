variable "location" {
  description = "Azure region where the lab resources will be deployed."
  type        = string
  default     = "westeurope"
}

variable "prefix" {
  description = "Short prefix used in resource names."
  type        = string
  default     = "atl"
}

variable "environment" {
  description = "Environment label used in resource names and tags."
  type        = string
  default     = "lab"
}

variable "student_name" {
  description = "Optional student or owner label used for naming and tagging."
  type        = string
  default     = "shared"
}

variable "resource_group_name" {
  description = "Optional explicit resource group name. Leave null to use the naming convention."
  type        = string
  default     = null
}

variable "address_space" {
  description = "Address space for the lab virtual network."
  type        = list(string)
  default     = ["10.20.0.0/16"]
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the main lab subnet."
  type        = list(string)
  default     = ["10.20.1.0/24"]
}

variable "vm_enabled" {
  description = "Whether to create the development VM."
  type        = bool
  default     = false
}

variable "vm_size" {
  description = "Azure VM size for the development VM."
  type        = string
  default     = "Standard_B1s"
}

variable "vm_admin_username" {
  description = "Administrator username for the Linux VM."
  type        = string
  default     = "azureuser"
}

variable "vm_admin_ssh_public_key" {
  description = "SSH public key for the Linux VM administrator."
  type        = string
  default     = null
}

variable "vm_public_access_enabled" {
  description = "Whether the VM should have a public IP and SSH access rule."
  type        = bool
  default     = false
}

variable "allowed_management_cidrs" {
  description = "CIDR blocks allowed to reach the VM management port when public access is enabled."
  type        = list(string)
  default     = []
}

variable "function_app_name" {
  description = "Optional explicit Function App name. Leave null to use the generated naming convention."
  type        = string
  default     = null
}

variable "storage_container_name" {
  description = "Blob container name created for lab exercises."
  type        = string
  default     = "labdata"
}

variable "tags" {
  description = "Additional tags applied to supported resources."
  type        = map(string)
  default = {
    project = "azure-training-lab"
  }
}

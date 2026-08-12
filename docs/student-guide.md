# Student Guide

## Before You Start
Make sure you have:
- an Azure subscription
- Azure CLI installed
- Terraform installed
- permission to create resources in your Azure subscription

## Authentication
Sign in to Azure:

```powershell
az login
```

Optional: choose the right subscription:

```powershell
az account set --subscription "<your-subscription>"
```

## Configure Variables
Copy the example variable file:

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

Edit the values you need:
- choose a region
- set your `student_name`
- decide whether the Azure VM should be enabled
- if you enable VM public access, restrict `allowed_management_cidrs`
- provide your SSH public key if you use the VM

Important:
- if `vm_enabled = true`, you must provide `vm_admin_ssh_public_key`
- if `vm_public_access_enabled = true`, you should set at least one value in `allowed_management_cidrs`
- try to keep `prefix`, `environment`, and `student_name` simple because they are used to build Azure resource names

## Terraform Commands
```powershell
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

When you finish the lab:

```powershell
terraform destroy
```

## Security Notes
- Do not commit your real `terraform.tfvars`.
- Do not place private SSH keys in the repository.
- Prefer keeping VM public access disabled.
- Do not store secrets in Terraform files.

## Learning Goals Supported By V1
- Azure resource groups
- networking basics
- NSGs and subnet association
- optional Azure VM basics
- Storage Account and Blob container concepts
- Key Vault basics
- Azure Functions foundations
- managed identity and RBAC concepts

# Azure Training Lab

Infrastructure as Code with Terraform for a reusable, low-cost Microsoft Azure training environment.

## Objective
This repository provides a simple Azure lab foundation for demos, courses, and student practice. The design favors clarity, low cost, quick deployment, and quick destruction over enterprise-grade complexity, with a Microsoft-first Azure profile.

## What This V1 Includes
- Azure Resource Group
- Virtual Network, subnet, and Network Security Group
- Optional Azure VM
- Storage Account and Blob container
- Azure Key Vault
- Linux Function App on a Consumption plan
- Managed Identity and basic RBAC for future exercises

## What This V1 Does Not Include
- Remote Terraform backend
- Terraform modules
- Power Platform provisioning
- Expensive AI or RAG services by default

## Architecture Summary
The first version intentionally keeps everything in root Terraform files so students can read the infrastructure end to end. Networking is limited to a single VNet and subnet. The Azure VM is optional and disabled by default because the broader teaching environment can already rely on an external Ubuntu VPS. Azure Functions is included as an affordable serverless foundation for later labs, keeping the Azure side centered on Microsoft-native services.

More detail: [docs/architecture.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/docs/architecture.md)
Historical context: [docs/architecture-context.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/docs/architecture-context.md)
Daily Git flow: [docs/pr-workflow.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/docs/pr-workflow.md)

## Requirements
- Azure subscription
- Azure CLI
- Terraform

Suggested minimum versions:
- Azure CLI 2.50+
- Terraform 1.6+

## Authentication
Authenticate with Azure CLI before planning or applying:

```powershell
az login
az account show
```

If needed, select the target subscription:

```powershell
az account set --subscription "<subscription-id-or-name>"
```

## Quick Start
1. Clone the repository.
2. Copy `terraform.tfvars.example` to `terraform.tfvars`.
3. Set values that match your region, naming, and optional VM access strategy.
4. Run the Terraform workflow below.

## Terraform Workflow
Initialize:

```powershell
terraform init
```

Format:

```powershell
terraform fmt
```

Validate:

```powershell
terraform validate
```

Preview:

```powershell
terraform plan
```

Deploy:

```powershell
terraform apply
```

Destroy when the lab is no longer needed:

```powershell
terraform destroy
```

## GitHub Actions Validation
This repository includes a GitHub Actions workflow in [.github/workflows/terraform-validate.yml](/E:/Rafael/Proyectos/Terraform/azure-training-lab/.github/workflows/terraform-validate.yml).

It runs on:
- `push` to `main`
- `pull_request` targeting `main`

The workflow checks:
- `terraform fmt -check -recursive`
- `terraform init -backend=false -input=false`
- `terraform validate -no-color`
- `tflint --init`
- `tflint --recursive`

This means the first push to `main` can be validated automatically, and future changes can move to a Pull Request flow with the same Terraform checks.

## Variables
The main variables are:
- `location`
- `prefix`
- `environment`
- `student_name`
- `vm_enabled`
- `vm_size`
- `vm_public_access_enabled`
- `allowed_management_cidrs`
- `tags`

See [terraform.tfvars.example](/E:/Rafael/Proyectos/Terraform/azure-training-lab/terraform.tfvars.example) for a starter configuration.

## Cost Guidance
- The VM is optional because it is one of the most visible cost drivers.
- The VM is disabled by default because an external Ubuntu VPS can already cover broader teaching needs.
- The Function App uses a Consumption plan.
- Storage uses Standard locally redundant storage.
- No premium networking or AI services are included by default.

More detail: [docs/cost-control.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/docs/cost-control.md)

## Security Guidance
- Never commit secrets or real `.tfvars` values.
- If you enable the Azure VM, use SSH public keys instead of passwords.
- Keep VM public access disabled unless it is needed for a class.
- Restrict inbound management access with `allowed_management_cidrs`.
- Outputs intentionally avoid secret values.

## Repository Structure
```text
azure-training-lab/
  AGENTS.md
  README.md
  .gitignore
  main.tf
  providers.tf
  versions.tf
  variables.tf
  outputs.tf
  terraform.tfvars.example
  docs/
    architecture.md
    cost-control.md
    student-guide.md
  scripts/
    README.md
```

## Roadmap
- V1: educational Azure infrastructure baseline
- V1.1: extend GitHub Actions with TFLint and security scanning
- V1.2: additional security improvements
- V2: module-based refactor
- V2.1: remote state in Azure Storage
- V2.2: sample Azure Functions code
- V3: monitoring and Application Insights
- V3.1: container and App Service examples
- V4: optional data and AI integrations

## Notes For Contributors And Future Agents
Read [AGENTS.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/AGENTS.md) and [docs/architecture-context.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/docs/architecture-context.md) before making major architectural changes.

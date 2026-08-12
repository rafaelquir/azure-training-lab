# Architecture

## Purpose
This document is the operational architecture summary for Azure Training Lab V1.

For historical context, architectural rationale, and long-term rules, use [architecture-context.md](/E:/Rafael/Proyectos/Terraform/azure-training-lab/docs/architecture-context.md) as the canonical reference.

## V1 Scope
The first version provides:
- one Resource Group as the lab boundary
- one VNet, one subnet, and one NSG for core networking concepts
- one optional Azure VM for machine-based demos or administration
- one Storage Account with a private Blob container
- one Azure Key Vault
- one Linux Function App on a Consumption plan
- one managed identity on the Function App
- basic RBAC so the Function App can reach Storage and Key Vault

## Architecture Profile
- Microsoft-first Azure lab
- educational before enterprise
- low cost by default
- easy to deploy
- easy to destroy
- readable Terraform without early modularization

## Key Design Choices
### Flat Terraform layout
The root Terraform files remain intentionally simple so students can understand the full environment end to end.

### Simple networking
V1 uses a single VNet and subnet to teach the basics without adding landing-zone complexity.

### Optional Azure VM
The Azure VM is optional and disabled by default. The broader teaching platform can already rely on an external Ubuntu VPS, so Azure stays focused on Microsoft-native learning scenarios.

### Serverless foundation
Azure Functions on a Consumption plan gives the lab a low-cost serverless building block for future exercises.

### Identity-first integration
Managed identity and RBAC are included to support later scenarios around Functions, Storage, and Key Vault without storing secrets in the repository.

### Beginner-friendly safeguards
The Terraform code includes basic validation checks so common mistakes fail early with clearer messages. For example, if someone enables the VM but forgets the SSH public key, Terraform should stop before trying to create resources.

## Current Resource Relationships
```text
Resource Group
  |
  +-- Networking
  |    +-- Virtual Network
  |    +-- Subnet
  |    +-- Network Security Group
  |    +-- Network Interface (optional)
  |    +-- Public IP (optional)
  |    +-- Azure VM (optional)
  |
  +-- Platform Services
       +-- Storage Account
       |    +-- Blob Container
       |
       +-- Key Vault
       |
       +-- Function App
            +-- Managed Identity
            +-- RBAC to Storage
            +-- RBAC to Key Vault
```

## Outside V1
Not part of the default V1 deployment:
- remote Terraform backend
- GitHub Actions CI
- Application Insights
- App Service or containers
- databases
- Power Platform
- expensive AI or RAG services

## Lifecycle
1. `terraform init`
2. `terraform fmt`
3. `terraform validate`
4. `terraform plan`
5. `terraform apply`
6. run the lab
7. `terraform destroy`

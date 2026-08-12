# Azure Training Lab - Architecture Context

## 1. Purpose
This document preserves the historical context, design goals, architectural decisions, and agreed scope for the `azure-training-lab` project.

It should be treated as a permanent context source for any person or AI agent working in this repository.

Before proposing important infrastructure changes, review:
1. `AGENTS.md`
2. `docs/architecture-context.md`
3. `README.md`
4. the current Terraform implementation

Do not change core architecture decisions without documenting why.

## 2. Project Origin
Azure Training Lab was created as an educational Microsoft Azure lab for classes, demos, hands-on learning, and Infrastructure as Code practice.

It is primarily intended for a Microsoft Certified Trainer who needs to show students how to create Azure infrastructure quickly, use it during a lab, and remove it afterwards.

The repository also serves as a public portfolio artifact that demonstrates:
- Microsoft Azure
- Terraform
- Infrastructure as Code
- Networking
- Security
- Azure Functions
- Storage
- Key Vault
- Virtual Machines
- Managed Identity
- RBAC
- Git and GitHub
- GitHub Actions
- DevOps
- Automation
- Cloud architecture

## 3. Fundamental Principle
This project is not meant to reproduce a production enterprise architecture in its first versions.

Its primary purpose is educational.

The infrastructure should be:
- easy to understand
- easy to deploy
- easy to destroy
- low cost
- modular in its evolution
- secure within a lab context
- reusable
- parameterized
- student-friendly
- easy to demonstrate during a class

Conceptual flow:

`Clone -> Configure -> terraform init -> terraform validate -> terraform plan -> terraform apply -> LAB -> terraform destroy`

Simple destruction of the environment is a core design requirement.

## 4. Cost Strategy
The lab should minimize Azure consumption.

Resources are mainly created during classes, practices, or demonstrations and should be removable afterwards.

Principles:
- use economical SKUs by default
- avoid unnecessary Premium services
- avoid expensive persistent services
- make costly components optional
- parameterize sizes
- document cost-generating resources
- avoid over-sizing
- allow full environment teardown with Terraform

The architecture should favor:

`create -> practice -> destroy`

instead of keeping the whole environment permanently active.

## 5. Conceptual Architecture
- Azure Resource Group as the lifecycle boundary
- One VNet, one subnet, and one NSG for core networking education
- Optional Azure VM with optional Public IP
- Storage Account plus Blob container
- Key Vault
- Function App
- Managed Identity and RBAC tying the platform services together

The Public IP should be avoidable or restricted whenever possible.

## 6. Resource Group
All primary lab infrastructure should be grouped so it can be identified and removed easily.

The real name must be parameterized and typically depends on:
- `prefix`
- `environment`
- `student_name`
- `location`

The Resource Group is also the logical boundary of the lab.

## 7. Networking
The lab should teach Azure networking fundamentals without introducing excessive complexity.

Include:
- one Azure Virtual Network
- at least one subnet for the VM and related resources
- one NSG to demonstrate inbound rules, outbound rules, ports, priorities, and association

Do not open administrative access broadly when it can be avoided.

If the VM needs SSH or RDP, restrict source access through variables rather than defaulting to `0.0.0.0/0`.

## 8. Development Virtual Machine
The lab may include an Azure VM for development, administration, and demonstration scenarios.

It supports practices related to:
- Azure administration
- networking
- development
- Azure CLI
- PowerShell
- Git
- Terraform
- application testing
- Storage access
- Key Vault access
- Azure Functions calls
- identity and permission testing

The VM must remain optional.

The size must be parameterized and default to a low-cost option.

Never store credentials in the repository.

The VM must connect to the VNet and the Public IP should be optional or clearly documented.

## 9. Storage Account
Create an economical Azure Storage Account to demonstrate:
- Storage Accounts
- Blob Storage
- containers
- app access
- Azure Functions integration
- authentication
- Managed Identity
- Terraform-based configuration

At least one Blob container should exist when useful.

Storage Account names must be globally unique. Avoid hardcoded names; use patterns such as `prefix`, `student_name`, and random suffixes.

## 10. Azure Key Vault
Create Azure Key Vault to introduce good secret-management practices.

Educational goals:
- create a Key Vault
- understand secrets
- separate configuration from credentials
- use RBAC
- access from apps, Functions, and VMs
- understand Managed Identity

Never store real secrets in Git or expose them through Terraform outputs.

## 11. Azure Functions
Azure Functions is part of the confirmed lab scope.

The goal is to teach serverless architecture and enable future work around:
- Function Apps
- HTTP triggers
- Storage
- configuration
- environment variables
- Managed Identity
- Key Vault
- APIs
- automation
- integration with other Azure services

Terraform should create the base platform for Functions without requiring a complex app deployment in V1.

## 12. Managed Identity
Managed Identity should be used where it adds educational value and reduces the need to handle secrets.

Core principle:

`Do not store a password if Azure can provide an identity.`

The initial implementation must still remain easy for students to understand.

## 13. RBAC
RBAC should be introduced progressively to teach Azure authorization.

Use least privilege where reasonable.

Good initial examples:
- Function App managed identity with Storage permissions
- Function App managed identity with Key Vault permissions

Do not create overly broad administrative permissions just to simplify Terraform.

## 14. Functions + Storage + Key Vault
One of the important educational scenarios is:

`HTTP request -> Azure Function -> Storage / Key Vault -> RBAC -> Managed Identity`

This allows the lab to teach serverless, identity, authorization, secrets, storage, networking, and Terraform together.

## 15. RAG and AI
The base infrastructure should not automatically deploy expensive AI architectures.

Avoid by default:
- GPU VMs
- large local models in Azure
- persistent LLM infrastructure
- costly Azure OpenAI usage
- unnecessary AI services

For RAG or AI courses, external infrastructure or a VPS may be more appropriate for cost control.

AI-related Azure services can be added later as optional modules.

## 16. Databases
The lab should remain conceptually open to future data modules such as:
- Azure SQL Database
- SQL Server
- Cosmos DB
- PostgreSQL
- MySQL

These are not required in V1 and should only be added when a lab needs them.

Principle:

`Do not pay for resources that are not being used.`

## 17. Power Platform
Power Platform is not part of Terraform Azure V1.

It belongs to separate Microsoft environments for Power Apps, Power Automate, Dataverse, Dynamics 365, and related security practices.

Do not automatically merge Azure infrastructure labs and Power Platform labs.

Future Azure-to-Power-Platform integrations can be added later as explicit scenarios.

## 18. Security Labs
Security testing must be controlled.

The base lab should not become intentionally insecure.

Deliberate vulnerabilities must:
- belong to specific labs
- be documented
- be switchable
- be isolated
- not be part of the secure default configuration

## 19. External Infrastructure / VPS
There is a hybrid cost-control strategy behind this project.

Azure should be used when the educational objective is learning Azure itself.

External infrastructure, including an Ubuntu VPS, can be used when running the workload in Azure adds little educational value while increasing cost.

Conceptual split:
- Azure Training Lab: Terraform, networking, Functions, Storage, Key Vault, optional VM, RBAC, security
- External VPS / local lab: AI workloads, RAG, containers, n8n, local LLMs, experimental tools, persistent development services

## 20. Terraform
Terraform is the main Infrastructure as Code tool in the project.

Students should learn:
- `terraform init`
- `terraform fmt`
- `terraform validate`
- `terraform plan`
- `terraform apply`
- `terraform destroy`

The infrastructure should remain readable.

Avoid excessive modularization in V1. Use the root layout:
- `main.tf`
- `providers.tf`
- `versions.tf`
- `variables.tf`
- `outputs.tf`

## 21. Variables
Students should not need to modify core Terraform files to personalize the lab.

Use variables such as:
- `location`
- `prefix`
- `environment`
- `student_name`
- `vm_enabled`
- `vm_size`
- `allowed_management_cidrs`
- `tags`
- `address_space`
- `subnet_address_prefixes`

Provide `terraform.tfvars.example`.

The real `terraform.tfvars` must not be committed when it can contain sensitive or user-specific values.

## 22. Naming
Names should be predictable and educational.

Conceptual pattern:

`<resource>-<prefix>-<environment>`

Examples:
- `rg-azlab-dev`
- `vnet-azlab-dev`
- `snet-development`
- `nsg-azlab-dev`
- `vm-azlab-dev`
- `kv-azlab-xxxxx`

Globally unique resources should add a suffix.

## 23. Tags
Use tags to teach basic governance.

Conceptual tags:
- `Environment = lab`
- `Project = azure-training-lab`
- `ManagedBy = Terraform`
- `Purpose = Training`
- `Owner = configurable`

Tags should be extendable through variables.

## 24. Terraform State
V1 uses local state first because it is easier for beginners and does not require prior infrastructure.

Remote backend support should come later in a separate lab around Azure Storage, remote state, and collaboration.

Do not require a remote backend in V1.

Never commit:
- `terraform.tfstate`
- `terraform.tfstate.backup`

## 25. Repository Security
`.gitignore` should exclude at least:
- `.terraform/`
- `*.tfstate`
- `*.tfstate.*`
- `crash.log`
- `crash.*.log`
- `*.tfvars`
- `!terraform.tfvars.example`
- `override.tf`
- `override.tf.json`
- `*_override.tf`
- `*_override.tf.json`

`.terraform.lock.hcl` should normally be kept in Git unless there is a specific reason not to.

Never commit:
- passwords
- client secrets
- tokens
- private certificates
- SSH private keys
- service principal credentials
- Azure credentials

## 26. Outputs
Terraform should return useful non-secret information such as:
- `resource_group_name`
- `location`
- `vnet_name`
- `subnet_id`
- `storage_account_name`
- `key_vault_name`
- `function_app_name`
- `vm_name`
- `vm_public_ip`

Outputs should be conditional when a resource is optional.

Never return secrets.

## 27. V1 Summary
V1 should provide:
- Resource Group
- networking foundation
- optional VM and optional Public IP
- Storage Account and Blob container
- Key Vault
- Function App
- Managed Identity
- RBAC

This keeps the first version practical, inexpensive, and extensible.

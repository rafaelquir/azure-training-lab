# AGENTS

## Objective
This repository builds an educational Azure lab with Terraform. The goal is to make Azure infrastructure easy to understand, quick to deploy before a class, useful during demos or hands-on exercises, and easy to destroy afterward to control cost.

## Mandatory Context Sources
Before major architecture changes, read:
1. `AGENTS.md`
2. `docs/architecture-context.md`
3. `README.md`
4. the current Terraform files

## Project Context
- Repository: `rafaelquir/azure-training-lab`
- Local workspace: `E:\Rafael\Proyectos\Terraform\azure-training-lab`
- Owner: Rafael Jose Quiroz Moros
- The instructor already has an Ubuntu VPS used as part of the broader teaching platform.
- Intended audiences:
  - instructor-led demos
  - students learning Azure
  - public educational readers
  - recruiters reviewing practical Terraform work
- This is a lab and portfolio project, not a production landing zone.

## Core Principles
- Prioritize simplicity, readability, and pedagogy over enterprise complexity.
- Keep the Azure side of the lab aligned with a Microsoft-first profile.
- Keep Azure costs low by default.
- Make deployment and teardown fast.
- Prefer parametrization over hardcoded values.
- Keep the first version understandable from the root Terraform files without modules.
- Use security practices that are reasonable for a lab without making the project hard for students to follow.

## Cost Philosophy
- Prefer inexpensive SKUs and serverless options.
- Make optional resources switchable through variables.
- Avoid premium or large services unless they are explicitly required for a lab scenario.
- Design for `terraform destroy` to work cleanly.
- Document cost-sensitive resources and tradeoffs.

## Included In V1
- Resource Group
- One Virtual Network
- One subnet for core resources
- One Network Security Group with minimal rules
- Optional Azure VM for scenarios that still need an in-Azure machine
- Storage Account for lab exercises
- Blob container for storage demos
- Azure Key Vault
- Azure Functions foundation
- Managed Identity on Function App
- Limited RBAC to prepare future exercises
- Useful non-secret outputs
- GitHub Actions workflow for Terraform validation
- TFLint configuration for Terraform linting

## Excluded From V1
- Remote Terraform backend
- Terraform modules
- Hub-spoke networking
- Production observability stack
- Azure OpenAI, GPU, RAG infrastructure, or other high-cost AI defaults
- Power Platform provisioning
- Replacing the instructor's external Ubuntu VPS

## Security Rules
- Never store passwords, secrets, tokens, Azure credentials, SSH private keys, or real `.tfvars` secrets in Git.
- Never commit `.terraform`, `terraform.tfstate`, or backup state files.
- Avoid open inbound access unless it is explicitly enabled by variables.
- Prefer managed identities when they improve the design without hiding the architecture from students.
- Keep outputs free of secrets.

## Terraform Conventions
- Use local state in V1.
- Keep the root layout simple: `main.tf`, `providers.tf`, `versions.tf`, `variables.tf`, `outputs.tf`.
- Use variables for region, naming, tags, and optional components.
- Keep the Azure VM disabled by default unless a concrete class scenario needs it.
- Use reproducible random suffixes for globally unique Azure names when necessary.
- Do not add `prevent_destroy = true` to core lab resources by default, because fast teardown is part of the educational design.
- Do not introduce modules yet unless the user explicitly asks for a later evolution.

## Git Strategy
- Initial repository setup happens before the first commit.
- Future work should follow:
  - `main`
  - feature branches
  - pull requests
- Pull requests should be validated by GitHub Actions before merge.
- Example future branches:
  - `feature/networking`
  - `feature/virtual-machine`
  - `feature/functions`
  - `feature/key-vault`
  - `feature/github-actions`
- Do not push or deploy without explicit user approval.

## Working Rules For Future Agents
Before important changes:
1. Inspect the repository.
2. Read this file and `docs/architecture-context.md`.
3. Check `git status`.
4. Avoid overwriting user work.
5. Explain meaningful design changes.
6. Run `terraform fmt` when Terraform is available.
7. Run `terraform validate` when Terraform is available.
8. Report clearly if local validation cannot be run.

## Roadmap
- V1: core Azure educational infrastructure
- V1.1: extend GitHub Actions with TFLint and security checks
- V1.2: security improvements
- V2: Terraform modules
- V2.1: remote state with Azure Storage
- V2.2: Azure Functions examples
- V3: monitoring and Application Insights
- V3.1: container and App Service examples
- V4: optional data and AI integrations

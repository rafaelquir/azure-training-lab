# Azure Training Lab Deployment Plan

## Status
In Progress

## Mode
NEW

## Summary
Create a low-cost, educator-friendly Azure lab foundation with Terraform using local state only.

## User Intent
- Build the first reusable Azure lab version for demos, classes, and student practice.
- Keep the design simple, explainable, fast to deploy, and fast to destroy.
- Avoid production-grade complexity and avoid high-cost AI or enterprise-only patterns.
- Do not deploy infrastructure automatically.

## Architecture Decisions
- IaC tool: Terraform.
- State: local state for V1.
- Scope: resource group, networking, optional development VM, storage account, key vault, Linux Function App, managed identity, limited RBAC, outputs, and documentation.
- Platform profile: Microsoft-first Azure lab, using an external Ubuntu VPS as the broader instructor environment when needed.
- VM choice: optional Azure VM disabled by default so the lab can focus on Azure-native services and keep costs lower.
- Functions choice: Linux Consumption plan for low-cost serverless training.
- Networking choice: single VNet with one subnet and one NSG for clarity.
- Security choice: no secrets in repo, no broad inbound exposure by default, public VM access controlled by variables.

## Exclusions
- No remote backend in V1.
- No GitHub Actions yet.
- No Azure OpenAI, GPU, RAG platform, or other high-cost AI services by default.
- No Power Platform provisioning in V1.
- No hub-spoke or enterprise landing zone patterns.

## Validation Notes
- Terraform CLI is not installed in the current environment as of August 12, 2026, so `terraform fmt`, `terraform init -backend=false`, and `terraform validate` cannot be executed locally right now.

## Approval Basis
The user provided an explicit implementation brief and requested repository scaffolding for V1, so that instruction is treated as approval for creating the initial non-deployed project files only.

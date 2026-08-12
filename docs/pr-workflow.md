# Pull Request Workflow

## Purpose
This guide explains the day-to-day Git workflow for `azure-training-lab`.

The goal is simple:
- keep `main` stable
- make changes in feature branches
- validate Terraform automatically in GitHub Actions
- merge only through Pull Requests

## Recommended Branch Strategy
Use `main` only as the stable branch.

Create a new branch for each change, for example:
- `feature/networking`
- `feature/functions`
- `feature/key-vault`
- `feature/github-actions`
- `feature/docs`

## Daily Workflow
### 1. Start from `main`
```powershell
git checkout main
git pull origin main
```

### 2. Create a feature branch
```powershell
git checkout -b feature/my-change
```

Example:

```powershell
git checkout -b feature/storage-improvements
```

### 3. Make your changes
Edit the Terraform or documentation files you need.

### 4. Validate locally
If Terraform is installed locally, run:

```powershell
terraform fmt -recursive
terraform init -backend=false
terraform validate
```

If the repository grows later, you can also add tools like TFLint or security scanners.

### 5. Review your Git changes
```powershell
git status
git diff
```

### 6. Stage and commit
```powershell
git add .
git commit -m "Short clear message"
```

Example:

```powershell
git commit -m "Add storage naming improvements"
```

### 7. Push the feature branch
```powershell
git push -u origin feature/my-change
```

### 8. Open a Pull Request
Open a Pull Request from your feature branch to `main` in GitHub.

The PR should trigger the GitHub Actions workflow that checks:
- `terraform fmt -check -recursive`
- `terraform init -backend=false -input=false`
- `terraform validate -no-color`

### 9. Wait for validation
Do not merge until:
- the GitHub Actions checks are green
- review comments are resolved
- the PR has the required approval

### 10. Merge to `main`
When checks pass and the PR is approved, merge it into `main`.

## Good Commit Messages
Good examples:
- `Add Function App outputs`
- `Harden storage account defaults`
- `Document PR workflow`
- `Refine VM validation rules`

Avoid vague messages like:
- `changes`
- `update`
- `fix stuff`

## Pull Request Checklist
Before opening or merging a PR, confirm:
- no secrets were added
- `terraform.tfvars` is not committed
- `.tfstate` files are not committed
- Terraform formatting is correct
- Terraform validation passes
- documentation is updated if the architecture changed

## Protected Main Branch
The expected repository policy is:
- no direct work on `main`
- no direct merge without PR
- required GitHub Actions checks
- required approval before merge

## If You Are Teaching With This Repo
For quick demos:
- keep changes small
- use one branch per topic
- merge only stable examples
- use `main` as the clean teaching baseline

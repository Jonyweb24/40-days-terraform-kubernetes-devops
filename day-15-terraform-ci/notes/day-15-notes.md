# Day 15 - Terraform CI with GitHub Actions

## What is CI?
Continuous Integration automatically checks code
when developers push changes or create pull requests.

## GitHub Actions Concepts
- Workflow
- Event
- Job
- Step
- Runner
- Action

## Terraform CI Commands

### Format
terraform fmt
terraform fmt -check -recursive

### Initialize
terraform init
terraform init -backend=false

### Validate
terraform validate

### Plan
terraform plan

## Workflow Events
- push
- pull_request
- workflow_dispatch

## GitHub Actions
- actions/checkout
- hashicorp/setup-terraform

## Important
- CI checks Terraform code.
- CI creates an execution plan.
- CI does not automatically apply infrastructure.
- Never commit Terraform state.
- Commit .terraform.lock.hcl.
- Use minimum GitHub token permissions.
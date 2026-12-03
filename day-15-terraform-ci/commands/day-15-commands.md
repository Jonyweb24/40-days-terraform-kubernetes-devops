# Day 15 - Commands

## Terraform
terraform version
terraform fmt -recursive
terraform fmt -check -recursive
terraform init
terraform validate
terraform plan

## Project-specific commands
terraform -chdir=day-15-terraform-ci init -backend=false
terraform -chdir=day-15-terraform-ci validate
terraform -chdir=day-15-terraform-ci plan

## Git
git status
git switch -c feature/add-redis-config
git add .
git commit -m "Add Redis configuration"
git push -u origin feature/add-redis-config

## GitHub
Create Pull Request
Review CI results
Merge after required checks pass
# Day 13 Commands

## Project Setup
mkdir -p day-13-terraform-backend/state

## Terraform Commands
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply

## State Commands
terraform state list
terraform state show local_file.backend_info

## Inspect State
ls -lh state/
python3 -m json.tool state/terraform.tfstate | less

## Outputs
terraform output
terraform output backend_type

## Backend Commands
terraform init -migrate-state
terraform init -reconfigurecd
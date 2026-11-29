# Day 11 Commands

## Navigate
cd ~/devops-40-days/day-11-terraform-advanced-modules

## Format
terraform fmt -recursive

## Initialize
terraform init

## Validate
terraform validate

## Development Plan
terraform plan -var-file="environments/development.tfvars"

## Development Apply
terraform apply -var-file="environments/development.tfvars"

## Testing Plan
terraform plan -var-file="environments/testing.tfvars"

## Production Plan
terraform plan -var-file="environments/production.tfvars"

## Outputs
terraform output
terraform output total_services
terraform output total_replicas
terraform output service_files
terraform output service_summaries

## Generated Files
ls -l generated/
cat generated/frontend-config.txt
cat generated/backend-config.txt
cat generated/database-config.txt

## State
terraform state list
terraform providers
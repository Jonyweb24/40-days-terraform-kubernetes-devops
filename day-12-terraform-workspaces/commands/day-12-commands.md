# Day 12 - Terraform Workspace Commands

## Navigate
cd ~/devops-40-days/day-12-terraform-workspaces

## Format
terraform fmt -recursive

## Initialize
terraform init

## Validate
terraform validate

## Show Current Workspace
terraform workspace show

## List Workspaces
terraform workspace list

## Create Workspaces
terraform workspace new development
terraform workspace new testing
terraform workspace new production

## Select Workspace
terraform workspace select development
terraform workspace select testing
terraform workspace select production

## Plan
terraform plan

## Apply
terraform apply

## Outputs
terraform output
terraform output current_workspace
terraform output environment
terraform output replicas

## State
terraform state list
terraform state show local_file.application_config

## Inspect Local Workspace State Directories
ls -la terraform.tfstate.d/
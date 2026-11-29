# Day 11 - Advanced Terraform Modules

## Topics
- Module Inputs
- Module Outputs
- Optional Variables
- Nullable Variables
- Input Validation
- Sensitive Variables
- Module Composition
- Module with count
- Module with for_each
- Environment Configurations
- Module Versioning

## Project
Multi-Environment Reusable Module System

## Modules
1. Service Module
2. Monitoring Module

## Environments
- Development
- Testing
- Production

## What I Learned
1. Reusable modules reduce code duplication.
2. Variables provide dynamic configuration.
3. Outputs return information from child modules.
4. Validation prevents invalid inputs.
5. count can conditionally create a module.
6. for_each creates multiple module instances.
7. Multiple child modules can be composed.
8. Different tfvars files can represent different environments.
9. Separate environments need proper state isolation.

## Important Functions
- alltrue()
- can()
- regex()
- merge()
- sum()
- keys()
- values()
- jsonencode()

## Commands
- terraform fmt -recursive
- terraform init
- terraform validate
- terraform plan
- terraform apply
- terraform output
- terraform state list
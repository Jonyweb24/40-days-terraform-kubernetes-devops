# Day 14 - Terraform with Floci

## What is Floci?
Floci is a local AWS emulator.

## Default Endpoint
http://localhost:4566

## Docker
- docker compose up -d
- docker compose ps
- docker compose logs
- docker compose down

## Terraform AWS Provider
- hashicorp/aws
- Local test credentials
- Custom service endpoints

## S3
- aws_s3_bucket
- aws_s3_object

## DynamoDB
- aws_dynamodb_table
- Partition Key
- PAY_PER_REQUEST

## Terraform Workflow
- terraform init
- terraform fmt
- terraform validate
- terraform plan
- terraform apply
- terraform state list
- terraform output
- terraform destroy

## Important Difference
S3 Resource != S3 Backend

## Endpoint
http://localhost:4566

## Important
Floci creates local emulated resources.
It does not create real AWS resources.
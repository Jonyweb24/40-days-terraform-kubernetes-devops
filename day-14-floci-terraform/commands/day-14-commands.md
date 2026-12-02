# Day 14 - Commands

## Docker
docker --version
docker compose version
docker info
docker compose up -d
docker compose ps
docker compose logs --tail=50 floci
docker compose down

## Floci Endpoint
curl -i http://localhost:4566

## Terraform
terraform fmt -recursive
terraform init
terraform providers
terraform validate
terraform plan
terraform apply

## State
terraform state list
terraform state show aws_s3_bucket.app_assets
terraform output

## AWS CLI
aws --version

aws --endpoint-url=http://localhost:4566 \
  s3api list-buckets

aws --endpoint-url=http://localhost:4566 \
  dynamodb list-tables

## Cleanup
terraform plan -destroy
terraform destroy


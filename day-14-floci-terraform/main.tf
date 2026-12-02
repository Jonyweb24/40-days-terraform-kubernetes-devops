resource "aws_s3_bucket" "app_assets" {
  bucket = var.bucket_name

  tags = {
    Name        = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_object" "project_readme" {
  bucket = aws_s3_bucket.app_assets.id

  key = "docs/README.txt"

  content = <<-EOT
   DEVOPS DAY 14 PROJECT 

   Project: ${var.project_name}
   Environment : ${var.environment}
   Owner: ${var.owner}

   Storage: Local S3 through Floci
   Provisioned By: Terraform

   Status:ACTIVE
  EOT 

  content_type = "text/plain"
}

resource "aws_dynamodb_table" "app_items" {
  name         = "devops-day14-items"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name        = "DevOps Day 14 Items"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

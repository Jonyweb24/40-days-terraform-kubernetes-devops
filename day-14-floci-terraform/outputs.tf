output "project_name" {
  value = var.project_name
}
output "s3_bucket_name" {
  value = aws_s3_bucket.app_assets.bucket
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.app_assets.arn
}

output "s3_object_key" {
  value = aws_s3_object.project_readme.key
}

output "environment" {
  value = var.environment
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.app_items.name
}

output "dynamodb_table_arn" {
  value = aws_dynamodb_table.app_items.arn
}


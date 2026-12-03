output "project_name" {
  value = var.project_name
}

output "environment" {
  value = var.environment
}

output "application_port" {
  value = var.application_port
}

output "generated_files" {
  value = [
    local_file.project_info.filename,
    local_file.deployment_config.filename
  ]
}
output "redis_config_file" {
  value = local_file.redis_config.filename
}
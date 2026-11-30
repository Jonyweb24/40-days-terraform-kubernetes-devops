output "current_workspace" {

  description = "Currently selected Terraform workspace"
  value       = terraform.workspace
}

output "environment" {
  description = "Current deployment environment"
  value       = local.current_config.environment
}

output "application_port" {
  description = "Application port"

  value = local.current_config.application_port

}

output "replicas" {
  description = "Application replicas"
  value       = local.current_config.replicas
}

output "monitoring_enabled" {
  description = "Monitoring status"
  value       = local.current_config.monitoring
}

output "generated_files" {
  description = "Generated configuraion files"

  value = [
    local_file.application_config.filename,
    local_file.deployment_summary.filename
  ]
}

output "deployment_message" {
  description = "Deployment summary"
  value       = local.deployment_message

}

# advanced practice

output "production_monitoring_check" {
  description = "Checks whether production monitoring is enabled"

  value = (
    local.current_config.environment == "production"
    ? local.current_config.monitoring
    : null
  )
}

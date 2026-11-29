output "project_identifier" {
  description = "Project identifier"
  value       = local.project_identifier
}

output "environment" {
  description = "Current environment"
  value       = var.environment
}

output "total_services" {
  description = "Total number of services"
  value       = local.total_services
}

output "total_replicas" {
  description = "Total service replicas"
  value       = local.total_replicas
}

output "service_files" {
  description = "Generated service configuration files"

  value = {
    for name, service in module.services :
    name => service.config_file
  }
}

output "service_summaries" {
  description = "Service summaries returned by child modules"

  value = {
    for name, service in module.services :
    name => service.service_summary
  }
}

output "monitoring_file" {
  description = "Monitoring configuration file"

  value = (
    var.enable_monitoring
    ? module.monitoring[0].config_file
    : null
  )
}

output "monitoring_services" {
  description = "Services monitored by monitoring module"

  value = (
    var.enable_monitoring
    ? module.monitoring[0].monitored_services
    : []
  )
}

output "all_service_names" {
  description = "All configured service names"
  value       = local.service_names
}
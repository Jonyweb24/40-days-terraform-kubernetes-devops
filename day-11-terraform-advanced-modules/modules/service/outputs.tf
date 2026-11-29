output "config_file" {
  description = "Generated service configuration file"
  value       = local_file.service_config.filename
}

output "service_summary" {
  description = "Service information"

  value = {
    name        = var.service_name
    port        = var.service_port
    replicas    = var.replicas
    environment = var.environment
    owner       = var.owner
  }
}

output "replica_count" {
  description = "Number of replicas"
  value       = var.replicas
}
output "config_file" {
  description = "Monitoring configuration file"
  value       = local_file.monitoring_config.filename
}

output "monitored_services" {
  description = "Services included in monitoring"
  value       = var.monitored_services
}
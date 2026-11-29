resource "local_file" "monitoring_config" {

  filename = "${path.root}/generated/monitoring-config.txt"

  content = <<-EOT
    MONITORING CONFIGURATION

    Project: ${var.project_name}

    Environment: ${var.environment}

    Monitoring Level: ${var.monitoring_level}

    Monitored Services:

    ${join("\n", var.monitored_services)}

    Monitoring Status: ENABLED
  EOT

}
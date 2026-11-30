terraform {

  required_version = ">= 1.5.0"

  required_providers {

    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }

  }
}

provider "local" {}


resource "local_file" "application_config" {

  filename = "${path.root}/generated/${terraform.workspace}-application-config.txt"

  content = <<-EOT
    APPLICATION CONFIGURATION

    Project: ${var.project_name}

    Workspace: ${terraform.workspace}

    Environment: ${local.current_config.environment}

    Owner: ${var.owner}

    Application Port: ${local.current_config.application_port}

    Replicas: ${local.current_config.replicas}

    Monitoring: ${local.current_config.monitoring}

    Status: ACTIVE
  EOT

}


resource "local_file" "deployment_summary" {

  filename = "${path.root}/generated/${terraform.workspace}-deployment-summary.txt"

  content = <<-EOT
    DEPLOYMENT SUMMARY

    Project: ${var.project_name}

    Workspace: ${terraform.workspace}

    Environment: ${local.current_config.environment}

    Deployment: ${local.deployment_message}

    Total Replicas: ${local.current_config.replicas}
  EOT

}
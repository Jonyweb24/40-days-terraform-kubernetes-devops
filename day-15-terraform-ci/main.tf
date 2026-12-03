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

resource "local_file" "project_info" {
  filename        = "${path.module}/project-info.txt"
  file_permission = "0644"

  content = <<-EOT
    TERRAFORM CI PROJECT

    Project: ${var.project_name}
    Environment: ${var.environment}
    Owner: ${var.owner}

    Managed By: Terraform
    CI Tool: Github Actions

    Status: VALIDATED
  EOT
}

resource "local_file" "deployment_config" {
  filename        = "${path.module}/deployment-config.txt"
  file_permission = "0644"

  content = <<-EOT
    DEPLOYMENT CONFIGURATION

    Project: ${var.project_name}
    Environment: ${var.environment}
    Application Port: ${var.application_port}
    Monitoring: ${var.enable_monitoring}

    Status: READY FOR REVIEW
  EOT
}

# Wrong to debug
resource "local_file" "test_config" {
  filename = "${path.module}/test.txt"
  content  = "Testing CI"
}

resource "local_file" "wrong_config" {
  filename = "wrong.txt"
  content  = "Testing"
}

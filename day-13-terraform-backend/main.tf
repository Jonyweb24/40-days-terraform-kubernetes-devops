terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }

  backend "local" {
    path = "state/terraform.tfstate"
  }
}
provider "local" {}

# Resource
resource "local_file" "backend_info" {
  filename = "${path.module}/backend-info.txt"

  content = <<-EOT
    TERRAFORM BACKEND LAB

    Project: DevOps Day 13
    Backend: local
    State Location: state/terraform.tfstate

    Purpose:
    Learning Terraform Backend and State Management.

    Status:  ACTIVE
  EOT
}
#Resource
resource "local_file" "team_config" {
  filename = "${path.module}/team-config.txt"

  content = <<-EOT
      TEAM TERRAFORM CONFIGURATION

      Team: DevOps Team
      Backend: Local Backend
      State Management: Enabled

      Future Backend: AWS S3
      State Locking: Backend Dependent
  EOT 
}

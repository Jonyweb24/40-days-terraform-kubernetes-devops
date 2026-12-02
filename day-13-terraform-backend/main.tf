terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }

  backend "local" {
    path = "state/terraform-day-13.tfstate"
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

# self test
resource "local_file" "DB" {
  filename = "${path.module}/terraform-db.txt"

  content = <<-EOT
   TERRFORM DB SAMPLE
    
    Project: DevOps Day 13
    Storage: DB 
   content  = "Day 13 note: State file moved to state/terraform-day13.tfstate\n"

  EOT 
}
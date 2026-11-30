locals {

  workspace_configs = {
    default = {

      environment      = "development"
      replicas         = 1
      application_port = 3000
      monitoring       = false
    }

    development = {
      environment      = "development"
      replicas         = 1
      application_port = 3000
      monitoring       = false
    }

    testing = {
      environment      = "testing"
      replicas         = 2
      application_port = 5000
      monitoring       = true
    }

    production = {
      environment      = "production"
      replicas         = 4
      application_port = 8080
      monitoring       = true
    }

    staging = {
      environment      = "testing"
      replicas         = 2
      application_port = 5001
      monitoring       = true
    }
  }

  current_config = local.workspace_configs[terraform.workspace]

  project_identifier = lower(
    replace(var.project_name, " ", "-")
  )

  workspace_name = terraform.workspace

  deployment_message = "${var.project_name} is running in ${local.current_config.environment}"
}
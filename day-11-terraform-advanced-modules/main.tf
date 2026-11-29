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

module "services" {

  source = "./modules/service"

  for_each = var.services

  project_name = var.project_name

  environment = var.environment

  owner = var.owner

  service_name = each.key

  service_port = each.value.port

  replicas = each.value.replicas

  description = each.value.description

  tags = local.common_metadata

}

module "monitoring" {

  source = "./modules/monitoring"

  count = var.enable_monitoring ? 1 : 0

  project_name = var.project_name

  environment = var.environment

  monitoring_level = var.monitoring_level

  monitored_services = local.service_names

}
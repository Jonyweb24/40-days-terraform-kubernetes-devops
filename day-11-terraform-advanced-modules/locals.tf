locals {
  project_identifier = lower(
    replace(var.project_name, " ", "-")
  )

  total_services = length(var.services)

  total_replicas = sum([
    for service in values(var.services) :
    service.replicas
  ])
  service_names = keys(var.services)

  environment_message = "${var.project_name} is running in ${var.environment} environment"

  common_metadata = merge(
    {
      Project     = local.project_identifier
      Environment = var.environment
      Owner       = var.owner
    },
    var.tags
  )
}   
variable "project_name" {
  description = "Name of the DevOps project"
  type        = string
  default     = "DevOps Advanced Module Project"
  nullable    = false
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
  nullable    = false


  validation {
    condition = contains(
      ["development", "testing", "production"],
      var.environment
    )

    error_message = "Environment must be development."
  }
}

variable "owner" {
  description = "Project owner or responsible team"
  type        = string
  default     = "DevOps Team"
  nullable    = false
}

variable "services" {
  description = "Service configuration"

  type = map(object({
    port        = number
    replicas    = number
    description = string
  }))

  nullable = false
  validation {
    condition = alltrue([
      for service in values(var.services) :
      service.port >= 1 &&
      service.port <= 65535 &&
      service.replicas >= 1
    ])

    error_message = "Every service must have a valid port and atleast one replica."
  }

  validation {
    condition = alltrue([
      for name in keys(var.services) :
      can(regex("^[a-z][a-z0-9-]*$", name))
    ])

    error_message = "Service name must start with a lowercase letter and contain only lowercase letters, numbers, or hyphen."
  }
}

variable "enable_monitoring" {
  description = "Whether monitoring configuration should be created"
  type        = bool
  default     = false
}

variable "monitoring_level" {
  description = "Monitoring level"
  type        = string
  default     = "basic"

  validation {
    condition = contains(
      ["basic", "advanced"],
      var.monitoring_level
    )

    error_message = "Monitoring level must be basic or advanced."
  }
}

variable "tags" {
  description = "Common project metadata"
  type        = map(string)
  default     = {}
}

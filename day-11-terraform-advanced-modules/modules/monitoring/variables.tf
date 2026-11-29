variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "monitoring_level" {
  description = "Monitoring level"
  type        = string

  validation {
    condition = contains(
      ["basic", "advanced"],
      var.monitoring_level
    )

    error_message = "Monitoring level must be basic or advanced."
  }
}

variable "monitored_services" {
  description = "List of services to monitor"
  type        = list(string)
}
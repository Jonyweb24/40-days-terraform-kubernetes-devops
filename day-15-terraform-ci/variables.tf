variable "project_name" {
  description = "Name of the Terraform CI project"
  type        = string
  default     = "DevOps Terraform CI"
}

variable "environment" {
  description = " Deployment environment"
  type        = string
  default     = "development"

  validation {
    condition = contains(
      ["development", "testing", "staging", "production"],
      var.environment
    )

    error_message = "Environment must be development,testing, or production."
  }
}

variable "owner" {
  description = "Project owner"
  type        = string
  default     = "DevOps Team"
}

variable "application_port" {
  description = "Application port"
  type        = number
  default     = 3000

  validation {
    condition = (
      var.application_port >= 1 &&
      var.application_port <= 65535
    )

    error_message = "Application port must be between 1 and 65535"
  }
}

variable "enable_monitoring" {
  description = "Enable application monitoring"
  type        = bool
  default     = true
}

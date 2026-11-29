variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "owner" {
  description = "Project owner"
  type        = string
  default     = "DevOps Team"
}

variable "service_name" {
  description = "Service name"
  type        = string
}

variable "service_port" {
  description = "Service port"
  type        = number

  validation {
    condition = (
      var.service_port >= 1 &&
      var.service_port <= 65535
    )

    error_message = "Service port must be between 1 and 65535."
  }
}

variable "replicas" {
  description = "Number of replicas"
  type        = number
  default     = 1

  validation {
    condition     = var.replicas >= 1
    error_message = "Replicas must be at least 1."
  }
}

variable "description" {
  description = "Service description"
  type        = string
}

variable "tags" {
  description = "Service metadata"
  type        = map(string)
  default     = {}
}
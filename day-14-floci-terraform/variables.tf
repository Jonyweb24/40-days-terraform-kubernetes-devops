variable "project_name" {
  description = "Name of the DevOps project"
  type        = string
  default     = "DevOps Day 14"
}

variable "bucket_name" {
  description = "Name of the  local S3 bucket"
  type        = string
  default     = "devops-day-14-terraform-lab"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"

  validation {
    condition = contains(
      ["development", "testing", "production"],
      var.environment
    )

    error_message = "Environment must be development, testing, or production."
  }
}

variable "owner" {
  description = "Project owner"
  type        = string
  default     = "DevOps Learner"
}
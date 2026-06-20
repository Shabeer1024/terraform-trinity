variable "project" {
  type        = string
  description = "Short project slug used as prefix for all resource names."

  validation {
    condition     = var.project != "changeme" && length(var.project) > 0
    error_message = "Set project to your actual project name before applying."
  }
}

variable "environment" {
  type        = string
  description = "Target environment: prod, nonprod, or dr."

  validation {
    condition     = contains(["prod", "nonprod", "dr"], var.environment)
    error_message = "environment must be one of: prod, nonprod, dr."
  }
}

variable "owner" {
  type        = string
  description = "Team or person responsible for this environment."
  default     = "platform-engineering"
}

variable "project" {
  type        = string
  description = "Short project slug. Used as the prefix for every resource name."

  # The template refuses to deploy itself. Configure me before you apply me.
  validation {
    condition     = var.project != "changeme" && length(var.project) > 0
    error_message = "Set `project` to something real — the template will not deploy itself unconfigured."
  }
}

variable "environment" {
  type        = string
  description = "Which face of the trinity to build."

  validation {
    condition     = contains(["prod", "nonprod", "dr"], var.environment)
    error_message = "There are three environments and only three: prod, nonprod, dr."
  }
}

variable "owner" {
  type        = string
  description = "Team or person who answers the 3am page."
  default     = "platform-engineering"
}

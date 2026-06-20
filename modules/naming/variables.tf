variable "project" {
  type        = string
  description = "Project slug."
}

variable "environment" {
  type        = string
  description = "Environment name."
}

variable "extra_tags" {
  type        = map(string)
  description = "Per-environment tags merged on top of the canonical set."
  default     = {}
}

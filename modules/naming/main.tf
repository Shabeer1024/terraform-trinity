locals {
  prefix = lower("${var.project}-${var.environment}")

  base_tags = {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
  }

  tags = merge(local.base_tags, var.extra_tags)
}

# The Rosetta Stone. One place that decides what things are called and how they
# are labelled. Every other module borrows from here so nothing has to guess.

locals {
  prefix = lower("${var.project}-${var.environment}")

  base_tags = {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
    stack       = "trinity"
  }

  tags = merge(local.base_tags, var.extra_tags)
}

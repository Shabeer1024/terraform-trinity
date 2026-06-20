module "stack" {
  source = "../../stack"

  project     = var.project
  environment = var.environment
  owner       = var.owner
}

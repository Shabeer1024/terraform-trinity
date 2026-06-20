module "naming" {
  source = "../modules/naming"

  project     = var.project
  environment = var.environment

  extra_tags = {
    owner    = var.owner
    scale    = tostring(local.this.scale)
    replicas = tostring(local.this.replicas)
    sku      = local.this.sku
    region   = local.this.region
  }
}

module "network" {
  source = "../modules/network"

  prefix    = module.naming.prefix
  location  = local.this.region
  vnet_cidr = local.this.vnet_cidr
  tags      = module.naming.tags
}

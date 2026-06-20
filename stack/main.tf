# ─────────────────────────────────────────────────────────────────────────────
#  The stack.
#
#  This is the only thing the three environments build. Prod, Non-Prod and DR
#  call this exact module with one different word. The personality of an entire
#  environment fits in a single string.
# ─────────────────────────────────────────────────────────────────────────────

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

# Pure flair. No resources, no cost, no state of consequence — just the thing
# that greets you when the plan settles.
module "banner" {
  source = "../modules/banner"

  environment = var.environment
  glyph       = local.this.glyph
  tagline     = local.this.tagline
  region      = local.this.region
  scale       = local.this.scale
  replicas    = local.this.replicas
  beacons     = local.beacons
  fortune     = local.fortune
}

# No resources. No state worth keeping. This module exists for exactly one
# reason: so that when your plan settles, something greets you by name and
# reminds you which of the three worlds you are standing in.

locals {
  banner = templatefile("${path.module}/templates/banner.tftpl", {
    upper_env = upper(var.environment)
    glyph     = var.glyph
    tagline   = var.tagline
    region    = var.region
    scale     = format("%.1f", var.scale)
    replicas  = var.replicas
    beacons   = var.beacons
    fortune   = var.fortune
  })
}

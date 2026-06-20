# ─────────────────────────────────────────────────────────────────────────────
#  The Trinity.
#
#  Everything in this project — naming, geography, scale, tags, the banner you
#  see on apply — is derived from this one map. Change a number here and the
#  whole environment reshapes itself. There is no second place to look.
#
#  prod      the real ones. full scale, primary region.
#  nonprod   the playground. break things here, not there.
#  dr        the lighthouse. paired region, warm, rarely needed, always lit.
# ─────────────────────────────────────────────────────────────────────────────

locals {
  trinity = {
    prod = {
      glyph     = "▲"
      tagline   = "Where the real ones live."
      region    = "centralindia"
      vnet_cidr = "10.0.0.0/16"
      scale     = 1.0
      replicas  = 3
      sku       = "Standard_D4s_v5"
    }
    nonprod = {
      glyph     = "◆"
      tagline   = "Break things here, not there."
      region    = "centralindia"
      vnet_cidr = "10.10.0.0/16"
      scale     = 0.3
      replicas  = 1
      sku       = "Standard_B2s"
    }
    dr = {
      glyph     = "✦"
      tagline   = "The lighthouse. Warm, paired, rarely needed — always lit."
      region    = "southindia"
      vnet_cidr = "10.20.0.0/16"
      scale     = 0.5
      replicas  = 2
      sku       = "Standard_D2s_v5"
    }
  }

  # The chosen one. Everything downstream reads from `this`.
  this = local.trinity[var.environment]

  # The order the three appear in the banner. Stable, ceremonial.
  env_order = ["prod", "nonprod", "dr"]

  # "○ prod        ● nonprod        ○ dr" — the active environment is lit.
  beacons = join("        ", [
    for e in local.env_order :
    "${e == var.environment ? "●" : "○"} ${e}"
  ])

  # A small book of ops wisdom. The line you get is seeded from the environment
  # name, so it never drifts between plans — stable, but it feels alive.
  fortunes = [
    "terraform apply is a promise. terraform destroy is a confession.",
    "the state file remembers what you would rather forget.",
    "every 'it works on my laptop' is a future incident report.",
    "DR is a fire drill you fund hoping the building never burns.",
    "name things well — you will read them again at 3am.",
    "the best rollback is the one you never needed.",
    "drift happens. honesty about it is optional but recommended.",
    "a plan you did not read is a surprise you scheduled.",
  ]

  fortune = local.fortunes[
    parseint(substr(md5(var.environment), 0, 4), 16) % length(local.fortunes)
  ]
}

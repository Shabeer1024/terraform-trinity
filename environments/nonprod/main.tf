# ─────────────────────────────────────────────────────────────────────────────
#  This file is identical in prod/, nonprod/ and dr/. On purpose.
#
#  The three environments are the same code. Only their name (in terraform.tfvars)
#  and their state (in backend.tf) differ. If you ever feel the urge to edit one
#  of these and not the others — that urge is config drift. Edit the stack instead.
# ─────────────────────────────────────────────────────────────────────────────

module "stack" {
  source = "../../stack"

  project     = var.project
  environment = var.environment
  owner       = var.owner
}

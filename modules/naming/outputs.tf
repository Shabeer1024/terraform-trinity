output "prefix" {
  description = "Deterministic name prefix, e.g. acme-prod. Append the component yourself: \"${var.project}-vnet\"."
  value       = local.prefix
}

output "tags" {
  description = "Canonical tag set for everything in this environment."
  value       = local.tags
}

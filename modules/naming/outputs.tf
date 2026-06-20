output "prefix" {
  description = "Resource name prefix, e.g. myapp-prod."
  value       = local.prefix
}

output "tags" {
  description = "Tag set applied to all resources."
  value       = local.tags
}

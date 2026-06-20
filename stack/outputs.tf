output "resource_group" {
  description = "Name of the resource group for this environment."
  value       = module.network.resource_group_name
}

output "vnet_id" {
  description = "Resource ID of the virtual network."
  value       = module.network.vnet_id
}

output "subnets" {
  description = "Map of subnet name to address prefix."
  value       = module.network.subnet_cidrs
}

output "tags" {
  description = "The canonical tag set applied to everything in this stack."
  value       = module.naming.tags
}

# Run `terraform output banner` any time you forget where you are.
output "banner" {
  description = "You are here."
  value       = module.banner.banner
}

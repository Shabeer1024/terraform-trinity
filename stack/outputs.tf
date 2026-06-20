output "resource_group" {
  description = "Name of the resource group."
  value       = module.network.resource_group_name
}

output "vnet_id" {
  description = "Resource ID of the virtual network."
  value       = module.network.vnet_id
}

output "subnets" {
  description = "Subnet name to address prefix mapping."
  value       = module.network.subnet_cidrs
}

output "tags" {
  description = "Tags applied to all resources in this environment."
  value       = module.naming.tags
}

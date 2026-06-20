output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "subnet_cidrs" {
  value = { for k, s in azurerm_subnet.this : k => one(s.address_prefixes) }
}

# A deliberately small, real network. RG + VNet + two subnets carved from the
# CIDR the trinity map handed down. Swap this module out for your hub-spoke or
# landing-zone network later — the stack will not notice.

locals {
  # Two /24-ish subnets carved deterministically from the VNet CIDR.
  subnets = {
    app  = cidrsubnet(var.vnet_cidr, 8, 0)
    data = cidrsubnet(var.vnet_cidr, 8, 1)
  }
}

resource "azurerm_resource_group" "this" {
  name     = "${var.prefix}-rg"
  location = var.location
  tags     = var.tags
}

resource "azurerm_virtual_network" "this" {
  name                = "${var.prefix}-vnet"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  address_space       = [var.vnet_cidr]
  tags                = var.tags
}

resource "azurerm_subnet" "this" {
  for_each = local.subnets

  name                 = "${var.prefix}-snet-${each.key}"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [each.value]
}

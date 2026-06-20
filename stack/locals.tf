locals {
  env_config = {
    prod = {
      region    = "centralindia"
      vnet_cidr = "10.0.0.0/16"
      scale     = 1.0
      replicas  = 3
      sku       = "Standard_D4s_v5"
    }
    nonprod = {
      region    = "centralindia"
      vnet_cidr = "10.10.0.0/16"
      scale     = 0.3
      replicas  = 1
      sku       = "Standard_B2s"
    }
    dr = {
      region    = "southindia"
      vnet_cidr = "10.20.0.0/16"
      scale     = 0.5
      replicas  = 2
      sku       = "Standard_D2s_v5"
    }
  }

  this = local.env_config[var.environment]
}

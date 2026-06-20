terraform {
  backend "azurerm" {
    # One state file per environment. This key is the only thing standing
    # between prod and a very bad afternoon. Keep it distinct, keep it remote.
    resource_group_name  = "tfstate-rg"
    storage_account_name = "changemetfstate"
    container_name       = "tfstate"
    key                  = "trinity/prod.tfstate"
  }
}

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  # subscription_id = "..."   # set via ARM_SUBSCRIPTION_ID or here
}

# Declared here so each environment root has its own variable surface, even
# though the values come from terraform.tfvars.
variable "project" {
  type    = string
  default = "changeme"
}

variable "environment" {
  type = string
}

variable "owner" {
  type    = string
  default = "platform-engineering"
}

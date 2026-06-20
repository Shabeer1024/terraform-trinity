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
}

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

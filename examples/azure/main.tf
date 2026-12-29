terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "naming" {
  source = "../../modules/naming"

  project     = "checkout"
  environment = "prod"
  owner       = "payments"
}

module "resource_group" {
  source = "../../modules/azure-resource-group"

  name     = "rg-${module.naming.name_prefix}"
  location = "eastus"
  tags     = module.naming.tags
}

output "resource_group_id" {
  value = module.resource_group.id
}

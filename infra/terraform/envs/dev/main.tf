locals {
  name_prefix = "berth-${var.environment}"

  tags = {
    project     = "berth"
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.name_prefix}"
  location = var.location
  tags     = local.tags
}

module "network" {
  source = "../../modules/network"

  name_prefix         = local.name_prefix
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = ["10.20.0.0/16"]

  subnets = {
    "aks-nodes"         = { address_prefixes = ["10.20.0.0/22"] }
    "private-endpoints" = { address_prefixes = ["10.20.8.0/24"] }
  }

  tags = local.tags
}

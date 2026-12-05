# One VNet + one subnet per entry in var.subnets.
# for_each (not count) so adding/removing a subnet never re-creates the others.

resource "azurerm_virtual_network" "this" {
  name                = "vnet-${var.name_prefix}"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.tags
}

resource "azurerm_subnet" "this" {
  for_each = var.subnets

  name                 = "snet-${each.key}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = each.value.address_prefixes

  # Private endpoints need this "Disabled" on the subnet they live in.
  private_endpoint_network_policies = each.value.private_endpoint_network_policies
}

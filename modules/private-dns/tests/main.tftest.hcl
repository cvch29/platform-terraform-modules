mock_provider "azurerm" {}

run "zonas" {
  command = plan
  variables {
    resource_group_name = "rg-test"
    virtual_network_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/v"
    zones               = { vault = "privatelink.vaultcore.azure.net" }
  }
  override_resource {
    target          = azurerm_private_dns_zone.this
    values          = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/privateDnsZones/z" }
    override_during = plan
  }
  assert {
    condition     = azurerm_private_dns_zone_virtual_network_link.this["vault"].registration_enabled == false
    error_message = "La VNet no debe autoregistrar en zonas privatelink."
  }
}

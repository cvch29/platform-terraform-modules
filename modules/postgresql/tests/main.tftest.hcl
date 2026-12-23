mock_provider "azurerm" {}

variables {
  name                = "psql-test"
  tenant_id           = "00000000-0000-0000-0000-000000000000"
  subnet_id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/v/subnets/s"
  private_dns_zone_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/privateDnsZones/z"
  administrator       = { name = "dba", object_id = "11111111-1111-1111-1111-111111111111" }
  resource_group_name = "rg-test"
  location            = "eastus2"
}

run "privado_y_sin_password" {
  command = plan
  assert {
    condition     = !azurerm_postgresql_flexible_server.this.public_network_access_enabled && !azurerm_postgresql_flexible_server.this.authentication[0].password_auth_enabled
    error_message = "Debe ser privado y solo con Entra ID."
  }
}

run "ha_no_admite_burstable" {
  command = plan
  variables {
    high_availability = true
  }
  expect_failures = [azurerm_postgresql_flexible_server.this]
}

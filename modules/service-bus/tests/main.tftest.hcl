mock_provider "azurerm" {}

run "sin_sas" {
  command = plan
  variables {
    name                = "sb-test"
    queues              = ["pedidos"]
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  assert {
    condition     = !azurerm_servicebus_namespace.this.local_auth_enabled && length(azurerm_servicebus_queue.this) == 1
    error_message = "Solo Entra ID."
  }
}

run "private_endpoint_exige_premium" {
  command = plan
  variables {
    name = "sb-test"
    private_endpoint = {
      subnet_id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/v/subnets/s"
      dns_zone_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/privateDnsZones/z"
    }
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  expect_failures = [azurerm_servicebus_namespace.this]
}

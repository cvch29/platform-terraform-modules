mock_provider "azurerm" {}

variables {
  name                = "acrtest"
  resource_group_name = "rg-test"
  location            = "eastus2"
}

run "sin_admin" {
  command = plan
  assert {
    condition     = azurerm_container_registry.this.admin_enabled == false
    error_message = "El usuario admin debe estar deshabilitado."
  }
}

run "basic" {
  command = plan
  variables {
    sku = "Basic"
  }
  assert {
    condition     = azurerm_container_registry.this.sku == "Basic" && azurerm_container_registry.this.zone_redundancy_enabled == false
    error_message = "Basic sin redundancia de zona."
  }
}

run "replicas_exigen_premium" {
  command = plan
  variables {
    replica_locations = ["centralus"]
  }
  expect_failures = [azurerm_container_registry.this]
}

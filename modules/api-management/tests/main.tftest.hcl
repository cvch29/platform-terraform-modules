mock_provider "azurerm" {}

variables {
  name                = "apim-test"
  publisher_name      = "Plataforma"
  publisher_email     = "api@example.com"
  resource_group_name = "rg-test"
  location            = "eastus2"
}

run "sin_red" {
  command = plan
  assert {
    condition     = azurerm_api_management.this.virtual_network_type == "None"
    error_message = "Sin subnet no hay integración de red."
  }
}

run "con_red" {
  command = plan
  variables {
    sku_name  = "StandardV2_1"
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/v/subnets/s"
  }
  assert {
    condition     = azurerm_api_management.this.virtual_network_type == "External"
    error_message = "Con subnet debe integrarse a la VNet."
  }
}

run "sku_invalido" {
  command = plan
  variables {
    sku_name = "Consumption_0"
  }
  expect_failures = [var.sku_name]
}

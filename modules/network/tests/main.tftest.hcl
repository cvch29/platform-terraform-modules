mock_provider "azurerm" {}

variables {
  name                = "vnet-test"
  resource_group_name = "rg-test"
  location            = "eastus2"
  address_space       = ["10.0.0.0/16"]
  subnets = {
    snet-aks = { address_prefix = "10.0.0.0/20" }
    snet-db  = { address_prefix = "10.0.16.0/28", delegation = "Microsoft.DBforPostgreSQL/flexibleServers" }
    snet-apim = {
      address_prefix = "10.0.17.0/27"
      rules          = { https = { priority = 100, source = "Internet", ports = ["443"] } }
    }
  }
}

run "subnets" {
  command = plan
  assert {
    condition     = length(azurerm_subnet.this) == 3 && length(azurerm_network_security_group.this) == 3
    error_message = "Debe haber un NSG por subnet."
  }
  assert {
    condition     = alltrue([for s in azurerm_subnet.this : s.default_outbound_access_enabled == false])
    error_message = "Sin salida implícita a Internet."
  }
  assert {
    condition     = azurerm_network_security_rule.this["snet-apim/https"].access == "Allow"
    error_message = "Falta la regla del NSG."
  }
}

run "cidr_invalido" {
  command = plan
  variables {
    address_space = ["10.0.0.0"]
  }
  expect_failures = [var.address_space]
}

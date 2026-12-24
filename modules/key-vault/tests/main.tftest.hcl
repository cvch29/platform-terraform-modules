mock_provider "azurerm" {}

variables {
  name                = "kv-test"
  tenant_id           = "00000000-0000-0000-0000-000000000000"
  resource_group_name = "rg-test"
  location            = "eastus2"
}

run "cerrado_por_defecto" {
  command = plan
  assert {
    condition     = !azurerm_key_vault.this.public_network_access_enabled && azurerm_key_vault.this.purge_protection_enabled && azurerm_key_vault.this.rbac_authorization_enabled
    error_message = "El vault debe ser privado, con RBAC y purge protection."
  }
}

run "publico" {
  command = plan
  variables {
    public_network_access = true
  }
  assert {
    condition     = azurerm_key_vault.this.public_network_access_enabled && azurerm_key_vault.this.network_acls[0].default_action == "Allow"
    error_message = "public_network_access debe abrir el vault a cualquier IP."
  }
}

run "private_endpoint" {
  command = plan
  variables {
    private_endpoint = {
      subnet_id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/v/subnets/s"
      dns_zone_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/privateDnsZones/z"
    }
  }
  assert {
    condition     = length(azurerm_private_endpoint.this) == 1
    error_message = "Falta el private endpoint."
  }
}

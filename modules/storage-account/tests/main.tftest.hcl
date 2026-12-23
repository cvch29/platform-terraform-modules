mock_provider "azurerm" {}

run "sin_llaves" {
  command = plan
  variables {
    name                = "sttest"
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  assert {
    condition     = !azurerm_storage_account.this.shared_access_key_enabled && !azurerm_storage_account.this.allow_nested_items_to_be_public
    error_message = "Sin llaves ni acceso público."
  }
}

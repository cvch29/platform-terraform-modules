mock_provider "azurerm" {}

variables {
  name                = "id-test"
  resource_group_name = "rg-test"
  location            = "eastus2"
}

run "identidad" {
  command = plan
  assert {
    condition     = length(azurerm_role_assignment.this) == 0
    error_message = "Sin roles por defecto."
  }
}

run "sin_owner" {
  command = plan
  variables {
    role_assignments = { x = { role = "Owner", scope = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/x" } }
  }
  expect_failures = [var.role_assignments]
}

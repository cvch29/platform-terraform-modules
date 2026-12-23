mock_provider "azurerm" {}

run "elastico" {
  command = plan
  variables {
    name                = "asp-test"
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  assert {
    condition     = azurerm_service_plan.this.os_type == "Linux" && azurerm_service_plan.this.maximum_elastic_worker_count == 5
    error_message = "Plan Linux elástico."
  }
}

run "consumo_no_admitido" {
  command = plan
  variables {
    name                = "asp-test"
    sku_name            = "Y1"
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  expect_failures = [var.sku_name]
}

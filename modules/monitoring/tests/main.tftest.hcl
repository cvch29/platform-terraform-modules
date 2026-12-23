mock_provider "azurerm" {}

run "workspace" {
  command = plan
  variables {
    name                = "log-test"
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  assert {
    condition     = length(azurerm_application_insights.this) == 0
    error_message = "Application Insights es opcional."
  }
}

run "retencion_invalida" {
  command = plan
  variables {
    name                = "log-test"
    retention_in_days   = 7
    resource_group_name = "rg-test"
    location            = "eastus2"
  }
  expect_failures = [var.retention_in_days]
}

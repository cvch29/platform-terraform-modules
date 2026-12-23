mock_provider "azurerm" {}

run "presupuesto" {
  command = plan
  variables {
    name              = "budget-test"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg"
    amount            = 100
    start_date        = "2027-01-01T00:00:00Z"
    contact_emails    = ["finops@example.com"]
  }
  assert {
    condition     = length(azurerm_consumption_budget_resource_group.this.notification) == 3
    error_message = "Faltan avisos."
  }
}

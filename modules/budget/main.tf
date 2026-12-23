resource "azurerm_consumption_budget_resource_group" "this" {
  name              = var.name
  resource_group_id = var.resource_group_id
  amount            = var.amount
  time_grain        = "Monthly"

  time_period {
    start_date = var.start_date
  }

  dynamic "notification" {
    for_each = { actual80 = ["Actual", 80], actual100 = ["Actual", 100], forecast110 = ["Forecasted", 110] }
    content {
      operator       = "GreaterThanOrEqualTo"
      threshold_type = notification.value[0]
      threshold      = notification.value[1]
      contact_emails = var.contact_emails
    }
  }
}

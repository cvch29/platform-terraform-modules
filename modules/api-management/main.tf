locals {
  consumption = startswith(var.sku_name, "Consumption")
}

resource "azurerm_api_management" "this" {
  name                          = var.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  publisher_name                = var.publisher_name
  publisher_email               = var.publisher_email
  sku_name                      = var.sku_name
  virtual_network_type          = var.subnet_id == null ? "None" : var.virtual_network_type
  public_network_access_enabled = true
  tags                          = var.tags

  identity {
    type = "SystemAssigned"
  }

  dynamic "virtual_network_configuration" {
    for_each = var.subnet_id == null ? [] : [var.subnet_id]
    content {
      subnet_id = virtual_network_configuration.value
    }
  }

  dynamic "security" {
    for_each = strcontains(var.sku_name, "V2_") || local.consumption ? [] : [1]
    content {
      backend_ssl30_enabled      = false
      backend_tls10_enabled      = false
      backend_tls11_enabled      = false
      frontend_ssl30_enabled     = false
      frontend_tls10_enabled     = false
      frontend_tls11_enabled     = false
      triple_des_ciphers_enabled = false
    }
  }

  timeouts {
    create = "3h"
    update = "3h"
    delete = "3h"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [hostname_configuration]
    precondition {
      condition     = !local.consumption || var.subnet_id == null
      error_message = "Consumption no admite integración de red: subnet_id debe ser null."
    }
  }
}

resource "azurerm_api_management_logger" "app_insights" {
  count = var.application_insights_connection_string == null ? 0 : 1

  name                = "appinsights"
  api_management_name = azurerm_api_management.this.name
  resource_group_name = var.resource_group_name

  application_insights {
    connection_string = var.application_insights_connection_string
  }
}

resource "azurerm_monitor_diagnostic_setting" "this" {
  count                      = var.log_analytics_workspace_id == null || local.consumption ? 0 : 1
  name                       = "platform"
  target_resource_id         = azurerm_api_management.this.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  dynamic "enabled_log" {
    for_each = ["allLogs"]
    content {
      category_group = enabled_log.value
    }
  }
}

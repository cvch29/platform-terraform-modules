resource "azurerm_container_registry" "this" {
  name                          = var.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  sku                           = var.sku
  admin_enabled                 = false
  anonymous_pull_enabled        = false
  public_network_access_enabled = var.public_network_access_enabled
  zone_redundancy_enabled       = var.sku == "Premium"
  tags                          = var.tags

  dynamic "georeplications" {
    for_each = var.replica_locations
    content {
      location                        = georeplications.value
      global_endpoint_routing_enabled = true
      zone_redundancy_enabled         = true
    }
  }

  lifecycle {
    prevent_destroy = true
    precondition {
      condition     = var.sku == "Premium" || (length(var.replica_locations) == 0 && var.public_network_access_enabled)
      error_message = "Las réplicas y el acceso solo privado requieren sku Premium."
    }
  }
}

resource "azurerm_role_assignment" "push" {
  for_each = var.push_principal_ids

  scope                = azurerm_container_registry.this.id
  role_definition_name = "AcrPush"
  principal_id         = each.value
  principal_type       = "ServicePrincipal"
}

resource "azurerm_monitor_diagnostic_setting" "this" {
  count                      = var.log_analytics_workspace_id == null ? 0 : 1
  name                       = "platform"
  target_resource_id         = azurerm_container_registry.this.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  dynamic "enabled_log" {
    for_each = ["allLogs"]
    content {
      category_group = enabled_log.value
    }
  }
}

output "workspace_id" {
  description = "ID del Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "application_insights_connection_string" {
  description = "Connection string de Application Insights."
  value       = one(azurerm_application_insights.this[*].connection_string)
  sensitive   = true
}

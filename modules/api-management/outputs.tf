output "id" {
  description = "ID de la instancia."
  value       = azurerm_api_management.this.id
}

output "gateway_url" {
  description = "URL del gateway."
  value       = azurerm_api_management.this.gateway_url
}

output "principal_id" {
  description = "Identidad administrada."
  value       = azurerm_api_management.this.identity[0].principal_id
}

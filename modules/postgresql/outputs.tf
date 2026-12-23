output "id" {
  description = "ID del servidor."
  value       = azurerm_postgresql_flexible_server.this.id
}

output "fqdn" {
  description = "Host."
  value       = azurerm_postgresql_flexible_server.this.fqdn
}

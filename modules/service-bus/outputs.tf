output "id" {
  description = "ID del namespace."
  value       = azurerm_servicebus_namespace.this.id
}

output "name" {
  description = "Nombre."
  value       = azurerm_servicebus_namespace.this.name
}

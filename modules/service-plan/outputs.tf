output "id" {
  description = "ID del plan."
  value       = azurerm_service_plan.this.id
}

output "name" {
  description = "Nombre."
  value       = azurerm_service_plan.this.name
}

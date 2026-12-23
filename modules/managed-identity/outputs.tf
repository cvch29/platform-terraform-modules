output "id" {
  description = "ID de la identidad."
  value       = azurerm_user_assigned_identity.this.id
}

output "client_id" {
  description = "Client ID."
  value       = azurerm_user_assigned_identity.this.client_id
}

output "principal_id" {
  description = "Object ID."
  value       = azurerm_user_assigned_identity.this.principal_id
}

output "id" {
  description = "ID de la cuenta."
  value       = azurerm_storage_account.this.id
}

output "name" {
  description = "Nombre."
  value       = azurerm_storage_account.this.name
}

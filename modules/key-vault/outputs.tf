output "id" {
  description = "ID del Key Vault."
  value       = azurerm_key_vault.this.id
}

output "name" {
  description = "Nombre."
  value       = azurerm_key_vault.this.name
}

output "uri" {
  description = "URI."
  value       = azurerm_key_vault.this.vault_uri
}

output "id" {
  description = "ID de la VNet."
  value       = azurerm_virtual_network.this.id
}

output "name" {
  description = "Nombre de la VNet."
  value       = azurerm_virtual_network.this.name
}

output "subnet_ids" {
  description = "ID de cada subnet."
  value       = { for k, a in azurerm_subnet_network_security_group_association.this : k => a.subnet_id }
}

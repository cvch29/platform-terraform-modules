output "zone_ids" {
  description = "ID de cada zona, ya enlazada a la VNet."
  value       = { for k, l in azurerm_private_dns_zone_virtual_network_link.this : k => l.private_dns_zone_id }
}

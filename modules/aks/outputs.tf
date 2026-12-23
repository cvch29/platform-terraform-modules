output "id" {
  description = "ID del clúster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "name" {
  description = "Nombre."
  value       = azurerm_kubernetes_cluster.this.name
}

output "oidc_issuer_url" {
  description = "Emisor OIDC (workload identity)."
  value       = azurerm_kubernetes_cluster.this.oidc_issuer_url
}

output "node_resource_group" {
  description = "Resource group de los nodos."
  value       = azurerm_kubernetes_cluster.this.node_resource_group
}

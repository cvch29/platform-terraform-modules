variable "resource_group_name" {
  description = "Resource group existente."
  type        = string
}

variable "tags" {
  description = "Etiquetas."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "virtual_network_id" {
  description = "VNet que resuelve las zonas."
  type        = string
}

variable "zones" {
  description = "Zonas por clave corta, ej. {vault = privatelink.vaultcore.azure.net}."
  type        = map(string)
}

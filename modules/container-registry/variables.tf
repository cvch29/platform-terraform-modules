variable "name" {
  description = "Nombre global (5-50, alfanumérico)."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]{5,50}$", var.name))
    error_message = "name: 5-50 caracteres alfanuméricos en minúscula."
  }
}

variable "resource_group_name" {
  description = "Resource group existente."
  type        = string
}

variable "location" {
  description = "Región de Azure."
  type        = string
}

variable "tags" {
  description = "Etiquetas."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "sku" {
  description = "Basic | Standard | Premium."
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku)
    error_message = "sku: Basic | Standard | Premium."
  }
}

variable "public_network_access_enabled" {
  description = "Endpoint público (los runners de GitHub lo necesitan para publicar)."
  type        = bool
  default     = true
}

variable "replica_locations" {
  description = "Regiones de réplica (Premium)."
  type        = set(string)
  default     = []
  nullable    = false
}

variable "push_principal_ids" {
  description = "Identidades con AcrPush, por nombre."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "log_analytics_workspace_id" {
  description = "Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico."
  type        = string
  default     = null
}

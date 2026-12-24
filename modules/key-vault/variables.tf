variable "name" {
  description = "Nombre global (3-24)."
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{1,22}[a-zA-Z0-9]$", var.name))
    error_message = "name: 3-24 caracteres, empieza con letra."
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

variable "tenant_id" {
  description = "Tenant de Entra ID."
  type        = string
}

variable "public_network_access" {
  description = "Acceso público desde cualquier IP (solo para pruebas). false = solo private endpoint y allowed_ip_ranges."
  type        = bool
  default     = false
  nullable    = false
}

variable "allowed_ip_ranges" {
  description = "IPs o CIDR públicos con acceso. Vacío = solo private endpoint."
  type        = list(string)
  default     = []
  nullable    = false
}

variable "role_assignments" {
  description = "Roles sobre el vault, por nombre (ej. Key Vault Secrets User)."
  type = map(object({
    role           = string
    principal_id   = string
    principal_type = optional(string, "ServicePrincipal")
  }))
  default  = {}
  nullable = false
}

variable "private_endpoint" {
  description = "Private endpoint: subnet y zona DNS privada. null = sin private endpoint."
  type = object({
    subnet_id   = string
    dns_zone_id = string
  })
  default = null
}

variable "log_analytics_workspace_id" {
  description = "Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico."
  type        = string
  default     = null
}

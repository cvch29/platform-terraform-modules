variable "name" {
  description = "Nombre del recurso."
  type        = string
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

variable "subnet_id" {
  description = "Subnet delegada a Microsoft.DBforPostgreSQL/flexibleServers."
  type        = string
}

variable "private_dns_zone_id" {
  description = "Zona <nombre>.private.postgres.database.azure.com enlazada a la VNet."
  type        = string
}

variable "administrator" {
  description = "Grupo de Entra ID administrador."
  type = object({
    name      = string
    object_id = string
  })
}

variable "postgres_version" {
  description = "Versión mayor."
  type        = string
  default     = "17"
}

variable "sku_name" {
  description = "SKU de cómputo (B_* sin alta disponibilidad)."
  type        = string
  default     = "B_Standard_B2s"
}

variable "storage_mb" {
  description = "Almacenamiento inicial."
  type        = number
  default     = 32768
}

variable "backup_retention_days" {
  description = "Retención de backups (7-35)."
  type        = number
  default     = 7
  validation {
    condition     = var.backup_retention_days >= 7 && var.backup_retention_days <= 35
    error_message = "backup_retention_days: 7-35."
  }
}

variable "geo_redundant_backup" {
  description = "Backup en la región pareja (solo al crear)."
  type        = bool
  default     = false
}

variable "high_availability" {
  description = "Réplica en otra zona."
  type        = bool
  default     = false
}

variable "databases" {
  description = "Bases de datos."
  type        = set(string)
  default     = []
  nullable    = false
}

variable "log_analytics_workspace_id" {
  description = "Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico."
  type        = string
  default     = null
}

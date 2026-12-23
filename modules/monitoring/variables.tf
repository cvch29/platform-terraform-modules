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

variable "retention_in_days" {
  description = "Retención de logs (30-730)."
  type        = number
  default     = 30
  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "retention_in_days: 30-730."
  }
}

variable "daily_quota_gb" {
  description = "Tope diario de ingesta en GB (-1 = sin tope)."
  type        = number
  default     = -1
}

variable "application_insights_name" {
  description = "Nombre de Application Insights. null = no se crea."
  type        = string
  default     = null
}

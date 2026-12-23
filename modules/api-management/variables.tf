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

variable "publisher_name" {
  description = "Organización que publica las APIs."
  type        = string
}

variable "publisher_email" {
  description = "Correo de contacto."
  type        = string
}

variable "sku_name" {
  description = "SKU_capacidad: Developer_1 (sin SLA), StandardV2_1, Premium_1…"
  type        = string
  default     = "Developer_1"
  validation {
    condition     = can(regex("^(Developer_1|Basic_[1-2]|Standard_[1-4]|Premium_[0-9]+|BasicV2_[0-9]+|StandardV2_[0-9]+|PremiumV2_[0-9]+)$", var.sku_name))
    error_message = "sku_name inválido."
  }
  validation {
    condition     = !startswith(var.sku_name, "Consumption")
    error_message = "Consumption no admite integración de red."
  }
}

variable "subnet_id" {
  description = "Subnet de integración. null = sin VNet."
  type        = string
  default     = null
}

variable "virtual_network_type" {
  description = "External | Internal (con subnet_id)."
  type        = string
  default     = "External"
  validation {
    condition     = contains(["External", "Internal"], var.virtual_network_type)
    error_message = "virtual_network_type: External | Internal."
  }
}

variable "application_insights_connection_string" {
  description = "Application Insights para el logger. null = sin logger."
  type        = string
  default     = null
  sensitive   = true
}

variable "log_analytics_workspace_id" {
  description = "Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico."
  type        = string
  default     = null
}

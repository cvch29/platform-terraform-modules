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

variable "sku" {
  description = "Standard | Premium."
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Standard", "Premium"], var.sku)
    error_message = "sku: Standard | Premium."
  }
}

variable "queues" {
  description = "Colas."
  type        = set(string)
  default     = []
  nullable    = false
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

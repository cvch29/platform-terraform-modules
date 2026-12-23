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

variable "sku_name" {
  description = "EP1-EP3 (Elastic Premium) o P0v3… (dedicado)."
  type        = string
  default     = "EP1"
  validation {
    condition     = can(regex("^(EP[1-3]|P[0-3]v[34])$", var.sku_name))
    error_message = "sku_name: EP1-EP3 o P0v3-P3v4."
  }
}

variable "maximum_elastic_worker_count" {
  description = "Instancias máximas (Elastic Premium)."
  type        = number
  default     = 5
}

variable "zone_balancing_enabled" {
  description = "Distribuir en zonas."
  type        = bool
  default     = false
}

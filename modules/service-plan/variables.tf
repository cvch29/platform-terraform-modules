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
  description = "Y1 (Consumption), B1-B3, S1-S3, EP1-EP3 (Elastic Premium) o P0v3… (dedicado). Los slots requieren S1 o superior."
  type        = string
  default     = "EP1"
  validation {
    condition     = can(regex("^(Y1|B[1-3]|S[1-3]|EP[1-3]|P[0-3]v[34])$", var.sku_name))
    error_message = "sku_name: Y1, B1-B3, S1-S3, EP1-EP3 o P0v3-P3v4."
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

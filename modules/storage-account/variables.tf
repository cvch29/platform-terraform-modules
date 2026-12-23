variable "name" {
  description = "Nombre global (3-24, alfanumérico)."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "name: 3-24 caracteres alfanuméricos en minúscula."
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

variable "replication" {
  description = "LRS | ZRS | GRS | GZRS."
  type        = string
  default     = "ZRS"
  validation {
    condition     = contains(["LRS", "ZRS", "GRS", "GZRS"], var.replication)
    error_message = "replication: LRS | ZRS | GRS | GZRS."
  }
}

variable "containers" {
  description = "Contenedores de blobs."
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

variable "allowed_ip_ranges" {
  description = "IPs públicas o rangos CIDR con acceso (solo sin private_endpoint)."
  type        = list(string)
  default     = []
}

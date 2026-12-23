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

variable "address_space" {
  description = "Rangos CIDR de la VNet."
  type        = list(string)
  validation {
    condition     = alltrue([for c in var.address_space : can(cidrhost(c, 0))])
    error_message = "address_space: CIDR válidos."
  }
}

variable "dns_servers" {
  description = "Servidores DNS. Vacío = DNS de Azure."
  type        = list(string)
  default     = []
  nullable    = false
}

variable "subnets" {
  description = "Subnets por nombre. delegation: servicio (ej. Microsoft.DBforPostgreSQL/flexibleServers); rules: reglas del NSG."
  type = map(object({
    address_prefix          = string
    delegation              = optional(string)
    default_outbound_access = optional(bool, false)
    rules = optional(map(object({
      priority    = number
      direction   = optional(string, "Inbound")
      access      = optional(string, "Allow")
      protocol    = optional(string, "Tcp")
      source      = string
      destination = optional(string, "VirtualNetwork")
      ports       = list(string)
    })), {})
  }))
  validation {
    condition     = alltrue([for s in values(var.subnets) : can(cidrhost(s.address_prefix, 0))])
    error_message = "subnets: address_prefix debe ser un CIDR."
  }
}

variable "peerings" {
  description = "VNets remotas por nombre (ID). El peering inverso se crea del otro lado."
  type        = map(string)
  default     = {}
  nullable    = false
}

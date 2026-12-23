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

variable "federated_credentials" {
  description = "Credenciales federadas por nombre. Azure admite 20 por identidad."
  type = map(object({
    issuer  = string
    subject = string
  }))
  default  = {}
  nullable = false
  validation {
    condition     = length(var.federated_credentials) <= 20
    error_message = "Azure admite 20 credenciales federadas por identidad."
  }
}

variable "role_assignments" {
  description = "Roles por nombre."
  type = map(object({
    role  = string
    scope = string
  }))
  default  = {}
  nullable = false
  validation {
    condition     = alltrue([for r in values(var.role_assignments) : !contains(["Owner", "User Access Administrator"], r.role)])
    error_message = "No se otorgan Owner ni User Access Administrator."
  }
}

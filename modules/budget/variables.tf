variable "name" {
  description = "Nombre del recurso."
  type        = string
}

variable "resource_group_id" {
  description = "ID del resource group."
  type        = string
}

variable "amount" {
  description = "Monto mensual en la moneda de la suscripción."
  type        = number
}

variable "start_date" {
  description = "Primer día del mes de inicio (RFC 3339)."
  type        = string
  validation {
    condition     = can(regex("^[0-9]{4}-[0-9]{2}-01T00:00:00Z$", var.start_date))
    error_message = "start_date: primer día de mes, YYYY-MM-01T00:00:00Z."
  }
}

variable "contact_emails" {
  description = "Correos a notificar."
  type        = list(string)
  validation {
    condition     = length(var.contact_emails) > 0
    error_message = "contact_emails: al menos uno."
  }
}

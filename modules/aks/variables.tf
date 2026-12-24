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
  description = "Subnet de los nodos."
  type        = string
}

variable "kubernetes_version" {
  description = "Versión al crear el clúster. null = la predeterminada de AKS."
  type        = string
  default     = null
}

variable "sku_tier" {
  description = "Free | Standard (SLA) | Premium (LTS)."
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Free", "Standard", "Premium"], var.sku_tier)
    error_message = "sku_tier: Free | Standard | Premium."
  }
}

variable "admin_group_object_ids" {
  description = "Grupos de Entra ID administradores del clúster (al menos uno: no hay cuentas locales)."
  type        = list(string)
  validation {
    condition     = length(var.admin_group_object_ids) > 0
    error_message = "admin_group_object_ids: sin cuentas locales hace falta al menos un grupo."
  }
}

variable "private_cluster_enabled" {
  description = "API server privado (requiere runners propios en la VNet)."
  type        = bool
  default     = false
}

variable "api_authorized_ip_ranges" {
  description = "CIDR con acceso al API server público. Vacío = cualquiera (con Entra ID)."
  type        = list(string)
  default     = []
  nullable    = false
}

variable "network_policy" {
  description = "calico | cilium | azure."
  type        = string
  default     = "calico"
  validation {
    condition     = contains(["calico", "cilium", "azure"], var.network_policy)
    error_message = "network_policy: calico | cilium | azure."
  }
}

variable "pod_cidr" {
  description = "CIDR de pods (overlay)."
  type        = string
  default     = "192.168.0.0/16"
}

variable "service_cidr" {
  description = "CIDR de Services."
  type        = string
  default     = "172.16.0.0/16"
}

variable "max_pods" {
  description = "Pods por nodo."
  type        = number
  default     = 110
}

variable "zones" {
  description = "Zonas de disponibilidad."
  type        = list(string)
  default     = ["1", "2", "3"]
}

variable "system_pool" {
  description = "Node pool de sistema. os_disk_size_gb null = el predeterminado de AKS (128 GB)."
  type = object({
    vm_size         = string
    min             = number
    max             = number
    os_disk_size_gb = optional(number)
  })
}

variable "node_pools" {
  description = "Node pools de usuario por nombre (minúsculas, hasta 9 caracteres)."
  type = map(object({
    vm_size         = string
    min             = number
    max             = number
    spot            = optional(bool, false)
    labels          = optional(map(string), {})
    taints          = optional(list(string), [])
    os_disk_size_gb = optional(number)
  }))
  validation {
    condition     = alltrue([for n in keys(var.node_pools) : can(regex("^[a-z][a-z0-9]{0,8}$", n))]) && length(var.node_pools) > 0
    error_message = "node_pools: al menos uno; nombres en minúscula de hasta 9 caracteres."
  }
}

variable "app_routing_enabled" {
  description = "NGINX administrado (Application Routing), para servicios con traffic.provider nginx."
  type        = bool
  default     = false
}

variable "container_registry_id" {
  description = "ACR del que descargan los nodos. null = no otorgar AcrPull."
  type        = string
  default     = null
}

variable "maintenance" {
  description = "Ventana semanal de actualizaciones (4 horas)."
  type = object({
    day        = optional(string, "Sunday")
    start_time = optional(string, "02:00")
    utc_offset = optional(string, "-05:00")
  })
  default = {}
}

variable "log_analytics_workspace_id" {
  description = "Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico."
  type        = string
  default     = null
}

terraform {
  required_version = ">= 1.9.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
  resource_provider_registrations = "none"
}

variable "resource_group_name" {
  description = "Lo crea y lo destruye la prueba."
  type        = string
}

variable "location" {
  description = "Región."
  type        = string
}

variable "suffix" {
  description = "Sufijo único."
  type        = string
}

variable "admin_group_object_id" {
  description = "Grupo de Entra ID administrador del clúster."
  type        = string
}

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = { purpose = "terratest" }
}

module "network" {
  source = "../../../modules/network"

  name                = "vnet-${var.suffix}"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  address_space       = ["10.99.0.0/16"]
  subnets             = { snet-aks = { address_prefix = "10.99.0.0/22", default_outbound_access = true } }
}

module "aks" {
  source = "../../../modules/aks"

  name                   = "aks-${var.suffix}"
  resource_group_name    = azurerm_resource_group.this.name
  location               = var.location
  tenant_id              = data.azurerm_client_config.current.tenant_id
  subnet_id              = module.network.subnet_ids["snet-aks"]
  admin_group_object_ids = [var.admin_group_object_id]
  sku_tier               = "Free"
  zones                  = ["1"]
  system_pool            = { vm_size = "Standard_D2s_v5", min = 1, max = 2 }
  node_pools             = { apps = { vm_size = "Standard_D2s_v5", min = 1, max = 2 } }
}

output "oidc_issuer_url" {
  description = "Emisor OIDC."
  value       = module.aks.oidc_issuer_url
}

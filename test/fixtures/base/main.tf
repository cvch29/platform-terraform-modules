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
  subnets = {
    snet-a = {
      address_prefix = "10.99.0.0/24"
      rules          = { https = { priority = 100, source = "VirtualNetwork", ports = ["443"] } }
    }
  }
}

module "private_dns" {
  source = "../../../modules/private-dns"

  resource_group_name = azurerm_resource_group.this.name
  virtual_network_id  = module.network.id
  zones               = { vault = "privatelink.vaultcore.azure.net" }
}

module "monitoring" {
  source = "../../../modules/monitoring"

  name                      = "log-${var.suffix}"
  application_insights_name = "appi-${var.suffix}"
  resource_group_name       = azurerm_resource_group.this.name
  location                  = var.location
}

module "identity" {
  source = "../../../modules/managed-identity"

  name                = "id-${var.suffix}"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  role_assignments    = { reader = { role = "Reader", scope = azurerm_resource_group.this.id } }
}

output "subnet_ids" {
  description = "Subnets."
  value       = module.network.subnet_ids
}

output "zone_ids" {
  description = "Zonas DNS."
  value       = module.private_dns.zone_ids
}

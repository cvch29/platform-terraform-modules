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
    key_vault {
      purge_soft_delete_on_destroy = false
    }
  }
  resource_provider_registrations = "none"
  storage_use_azuread             = true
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

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = { purpose = "terratest" }
}

module "storage" {
  source = "../../../modules/storage-account"

  name                = "st${var.suffix}"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  containers          = ["data"]
}

module "registry" {
  source = "../../../modules/container-registry"

  name                = "acr${var.suffix}"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
}

module "key_vault" {
  source = "../../../modules/key-vault"

  name                = "kv-${var.suffix}"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  tenant_id           = data.azurerm_client_config.current.tenant_id
}

module "service_bus" {
  source = "../../../modules/service-bus"

  name                = "sb-${var.suffix}"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  queues              = ["orders"]
}

output "storage_url" {
  description = "Listado de un contenedor."
  value       = "https://${module.storage.name}.blob.core.windows.net/data?restype=container&comp=list"
}

output "registry_url" {
  description = "API del registry."
  value       = "https://${module.registry.login_server}/v2/_catalog"
}

output "key_vault_url" {
  description = "API de secretos."
  value       = "${module.key_vault.uri}secrets?api-version=7.4"
}

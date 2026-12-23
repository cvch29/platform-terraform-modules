mock_provider "azurerm" {}

variables {
  name                   = "aks-test"
  resource_group_name    = "rg-test"
  location               = "eastus2"
  tenant_id              = "00000000-0000-0000-0000-000000000000"
  subnet_id              = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/v/subnets/s"
  admin_group_object_ids = ["11111111-1111-1111-1111-111111111111"]
  system_pool            = { vm_size = "Standard_D2s_v5", min = 1, max = 3 }
  node_pools             = { apps = { vm_size = "Standard_D4s_v5", min = 1, max = 5 } }
}

run "seguro_por_defecto" {
  command = plan
  override_resource {
    target          = azurerm_user_assigned_identity.this
    values          = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/i", principal_id = "22222222-2222-2222-2222-222222222222" }
    override_during = plan
  }
  assert {
    condition     = azurerm_kubernetes_cluster.this.local_account_disabled && azurerm_kubernetes_cluster.this.oidc_issuer_enabled && azurerm_kubernetes_cluster.this.workload_identity_enabled
    error_message = "Sin cuentas locales y con workload identity."
  }
  assert {
    condition     = azurerm_kubernetes_cluster.this.network_profile[0].dns_service_ip == "172.16.0.10"
    error_message = "dns_service_ip debe salir de service_cidr."
  }
}

run "sin_administradores" {
  command = plan
  variables {
    admin_group_object_ids = []
  }
  override_resource {
    target          = azurerm_user_assigned_identity.this
    values          = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/i", principal_id = "22222222-2222-2222-2222-222222222222" }
    override_during = plan
  }
  expect_failures = [var.admin_group_object_ids]
}

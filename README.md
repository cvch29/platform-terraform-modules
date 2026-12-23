# platform-terraform-modules

Módulos de Terraform de Azure, seguros por defecto y versionados con un tag para todo el repositorio. Los usa [`platform-infrastructure`](https://github.com/cvch29/platform-infrastructure); este repositorio no despliega nada.

| Módulo | Qué crea |
|---|---|
| `network` | VNet, subnets, un NSG por subnet y peerings opcionales |
| `private-dns` | Zonas DNS privadas enlazadas a la VNet |
| `monitoring` | Log Analytics y, opcional, Application Insights |
| `aks` | AKS con Entra ID (sin cuentas locales), workload identity, Key Vault CSI y node pools |
| `container-registry` | ACR sin usuario admin |
| `key-vault` | Key Vault con RBAC, purge protection y red cerrada |
| `api-management` | API Management, con VNet y diagnóstico opcionales |
| `service-plan` | App Service plan Linux para Function Apps |
| `storage-account` | Storage Account sin llaves y con red cerrada |
| `postgresql` | PostgreSQL Flexible Server en la VNet, solo Entra ID |
| `service-bus` | Service Bus sin SAS y sus colas |
| `managed-identity` | Identidad con credenciales federadas y roles |
| `budget` | Presupuesto mensual con avisos por correo |

## Usar un módulo

```hcl
module "key_vault" {
  source = "git::https://github.com/cvch29/platform-terraform-modules.git//modules/key-vault?ref=main"

  name                = "kv-miorg-dev"
  resource_group_name = azurerm_resource_group.this.name
  location            = "eastus2"
  tenant_id           = var.tenant_id
}
```

Por ahora con `?ref=main` (aún sin tags); al publicar versiones, fijar `?ref=vX.Y.Z` y Renovate propone las nuevas. Las variables están en el README de cada módulo (`modules/<módulo>/README.md`). Terraform ≥ 1.9 y azurerm 5.16 o superior.

## Cambiar un módulo

```bash
cd modules/key-vault
terraform init -backend=false && terraform fmt && terraform validate && terraform test
../../scripts/docs.sh   # si cambian variables u outputs (terraform-docs)
```

Los tests simulan el provider: no necesitan credenciales. El PR ejecuta lo mismo en todos los módulos, además de TFLint, terraform-docs, Trivy y Checkov (excepciones justificadas en `.trivyignore` y `.checkov.yaml`).

## Probar en Azure (Terratest)

`test/` despliega los módulos en una suscripción de pruebas, comprueba que un segundo plan no tenga cambios y los destruye. **Actions → terratest**, los sábados y antes de publicar.

| Prueba | Módulos | Suite |
|---|---|---|
| `TestBase` | network, private-dns, monitoring, managed-identity | fast |
| `TestServices` | storage-account, container-registry, key-vault, service-bus | fast |
| `TestAKS` | aks, network | full |

Sin prueba en Azure: api-management (tarda hasta una hora), postgresql, service-plan y budget.

Configuración: environment `terratest` con `AZURE_CLIENT_ID`, `AZURE_TENANT_ID` y `AZURE_SUBSCRIPTION_ID` (con la variable `AZURE_AUTH_TYPE` = `service-principal`, también `AZURE_CLIENT_SECRET`) de una identidad con credencial federada `repo:<org>/platform-terraform-modules:environment:terratest` y los roles Contributor y Role Based Access Control Administrator. Usar **una suscripción exclusiva**: al terminar se borran los resource groups `rg-tt-*`, y deben estar registrados los resource providers. Variables: `TERRATEST_ENABLED=true` (activa la ejecución programada) y `TERRATEST_AKS_ADMIN_GROUP`.

## Publicar

**Actions → release → Run workflow** con la versión:

- **major**: quita o renombra una variable u output, o hace que se recree un recurso.
- **minor**: módulo o variable opcional nuevos.
- **patch**: corrección sin cambios de interfaz.

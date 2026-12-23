# postgresql

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_administrator"></a> [administrator](#input\_administrator) | Grupo de Entra ID administrador. | <pre>object({<br/>    name      = string<br/>    object_id = string<br/>  })</pre> | n/a | yes |
| <a name="input_backup_retention_days"></a> [backup\_retention\_days](#input\_backup\_retention\_days) | Retención de backups (7-35). | `number` | `7` | no |
| <a name="input_databases"></a> [databases](#input\_databases) | Bases de datos. | `set(string)` | `[]` | no |
| <a name="input_geo_redundant_backup"></a> [geo\_redundant\_backup](#input\_geo\_redundant\_backup) | Backup en la región pareja (solo al crear). | `bool` | `false` | no |
| <a name="input_high_availability"></a> [high\_availability](#input\_high\_availability) | Réplica en otra zona. | `bool` | `false` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_postgres_version"></a> [postgres\_version](#input\_postgres\_version) | Versión mayor. | `string` | `"17"` | no |
| <a name="input_private_dns_zone_id"></a> [private\_dns\_zone\_id](#input\_private\_dns\_zone\_id) | Zona <nombre>.private.postgres.database.azure.com enlazada a la VNet. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_sku_name"></a> [sku\_name](#input\_sku\_name) | SKU de cómputo (B\_* sin alta disponibilidad). | `string` | `"B_Standard_B2s"` | no |
| <a name="input_storage_mb"></a> [storage\_mb](#input\_storage\_mb) | Almacenamiento inicial. | `number` | `32768` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet delegada a Microsoft.DBforPostgreSQL/flexibleServers. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | Tenant de Entra ID. | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_fqdn"></a> [fqdn](#output\_fqdn) | Host. |
| <a name="output_id"></a> [id](#output\_id) | ID del servidor. |
<!-- END_TF_DOCS -->

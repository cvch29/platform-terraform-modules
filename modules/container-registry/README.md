# container-registry

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre global (5-50, alfanumérico). | `string` | n/a | yes |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | Endpoint público (los runners de GitHub lo necesitan para publicar). | `bool` | `true` | no |
| <a name="input_push_principal_ids"></a> [push\_principal\_ids](#input\_push\_principal\_ids) | Identidades con AcrPush, por nombre. | `map(string)` | `{}` | no |
| <a name="input_replica_locations"></a> [replica\_locations](#input\_replica\_locations) | Regiones de réplica (Premium). | `set(string)` | `[]` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_sku"></a> [sku](#input\_sku) | Basic \| Standard \| Premium. | `string` | `"Standard"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID del registry. |
| <a name="output_login_server"></a> [login\_server](#output\_login\_server) | Login server. |
<!-- END_TF_DOCS -->

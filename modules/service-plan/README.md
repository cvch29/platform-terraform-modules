# service-plan

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_maximum_elastic_worker_count"></a> [maximum\_elastic\_worker\_count](#input\_maximum\_elastic\_worker\_count) | Instancias máximas (Elastic Premium). | `number` | `5` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_sku_name"></a> [sku\_name](#input\_sku\_name) | Y1 (Consumption), B1-B3, S1-S3, EP1-EP3 (Elastic Premium) o P0v3… (dedicado). Los slots requieren S1 o superior. | `string` | `"EP1"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |
| <a name="input_zone_balancing_enabled"></a> [zone\_balancing\_enabled](#input\_zone\_balancing\_enabled) | Distribuir en zonas. | `bool` | `false` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID del plan. |
| <a name="output_name"></a> [name](#output\_name) | Nombre. |
<!-- END_TF_DOCS -->

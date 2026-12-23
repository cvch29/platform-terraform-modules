# monitoring

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_application_insights_name"></a> [application\_insights\_name](#input\_application\_insights\_name) | Nombre de Application Insights. null = no se crea. | `string` | `null` | no |
| <a name="input_daily_quota_gb"></a> [daily\_quota\_gb](#input\_daily\_quota\_gb) | Tope diario de ingesta en GB (-1 = sin tope). | `number` | `-1` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_retention_in_days"></a> [retention\_in\_days](#input\_retention\_in\_days) | Retención de logs (30-730). | `number` | `30` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_application_insights_connection_string"></a> [application\_insights\_connection\_string](#output\_application\_insights\_connection\_string) | Connection string de Application Insights. |
| <a name="output_workspace_id"></a> [workspace\_id](#output\_workspace\_id) | ID del Log Analytics workspace. |
<!-- END_TF_DOCS -->

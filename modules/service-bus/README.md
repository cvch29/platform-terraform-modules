# service-bus

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_private_endpoint"></a> [private\_endpoint](#input\_private\_endpoint) | Private endpoint: subnet y zona DNS privada. null = sin private endpoint. | <pre>object({<br/>    subnet_id   = string<br/>    dns_zone_id = string<br/>  })</pre> | `null` | no |
| <a name="input_queues"></a> [queues](#input\_queues) | Colas. | `set(string)` | `[]` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_sku"></a> [sku](#input\_sku) | Standard \| Premium. | `string` | `"Standard"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID del namespace. |
| <a name="output_name"></a> [name](#output\_name) | Nombre. |
<!-- END_TF_DOCS -->

# api-management

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_application_insights_connection_string"></a> [application\_insights\_connection\_string](#input\_application\_insights\_connection\_string) | Application Insights para el logger. null = sin logger. | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_publisher_email"></a> [publisher\_email](#input\_publisher\_email) | Correo de contacto. | `string` | n/a | yes |
| <a name="input_publisher_name"></a> [publisher\_name](#input\_publisher\_name) | Organización que publica las APIs. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_sku_name"></a> [sku\_name](#input\_sku\_name) | SKU\_capacidad: Consumption\_0 (pago por uso, sin VNet ni logs en Log Analytics), Developer\_1 (sin SLA), StandardV2\_1, Premium\_1… | `string` | `"Developer_1"` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet de integración. null = sin VNet. | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |
| <a name="input_virtual_network_type"></a> [virtual\_network\_type](#input\_virtual\_network\_type) | External \| Internal (con subnet\_id). | `string` | `"External"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_gateway_url"></a> [gateway\_url](#output\_gateway\_url) | URL del gateway. |
| <a name="output_id"></a> [id](#output\_id) | ID de la instancia. |
| <a name="output_principal_id"></a> [principal\_id](#output\_principal\_id) | Identidad administrada. |
<!-- END_TF_DOCS -->

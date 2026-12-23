# budget

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_amount"></a> [amount](#input\_amount) | Monto mensual en la moneda de la suscripción. | `number` | n/a | yes |
| <a name="input_contact_emails"></a> [contact\_emails](#input\_contact\_emails) | Correos a notificar. | `list(string)` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | ID del resource group. | `string` | n/a | yes |
| <a name="input_start_date"></a> [start\_date](#input\_start\_date) | Primer día del mes de inicio (RFC 3339). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID del presupuesto. |
<!-- END_TF_DOCS -->

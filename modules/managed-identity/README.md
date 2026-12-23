# managed-identity

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_federated_credentials"></a> [federated\_credentials](#input\_federated\_credentials) | Credenciales federadas por nombre. Azure admite 20 por identidad. | <pre>map(object({<br/>    issuer  = string<br/>    subject = string<br/>  }))</pre> | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments) | Roles por nombre. | <pre>map(object({<br/>    role  = string<br/>    scope = string<br/>  }))</pre> | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_client_id"></a> [client\_id](#output\_client\_id) | Client ID. |
| <a name="output_id"></a> [id](#output\_id) | ID de la identidad. |
| <a name="output_principal_id"></a> [principal\_id](#output\_principal\_id) | Object ID. |
<!-- END_TF_DOCS -->

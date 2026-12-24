# key-vault

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allowed_ip_ranges"></a> [allowed\_ip\_ranges](#input\_allowed\_ip\_ranges) | IPs o CIDR públicos con acceso. Vacío = solo private endpoint. | `list(string)` | `[]` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre global (3-24). | `string` | n/a | yes |
| <a name="input_public_network_access"></a> [public\_network\_access](#input\_public\_network\_access) | Acceso público desde cualquier IP (solo para pruebas). false = solo private endpoint y allowed\_ip\_ranges. | `bool` | `false` | no |
| <a name="input_private_endpoint"></a> [private\_endpoint](#input\_private\_endpoint) | Private endpoint: subnet y zona DNS privada. null = sin private endpoint. | <pre>object({<br/>    subnet_id   = string<br/>    dns_zone_id = string<br/>  })</pre> | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments) | Roles sobre el vault, por nombre (ej. Key Vault Secrets User). | <pre>map(object({<br/>    role           = string<br/>    principal_id   = string<br/>    principal_type = optional(string, "ServicePrincipal")<br/>  }))</pre> | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | Tenant de Entra ID. | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID del Key Vault. |
| <a name="output_name"></a> [name](#output\_name) | Nombre. |
| <a name="output_uri"></a> [uri](#output\_uri) | URI. |
<!-- END_TF_DOCS -->

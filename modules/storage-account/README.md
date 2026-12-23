# storage-account

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allowed_ip_ranges"></a> [allowed\_ip\_ranges](#input\_allowed\_ip\_ranges) | IPs públicas o rangos CIDR con acceso (solo sin private\_endpoint). | `list(string)` | `[]` | no |
| <a name="input_containers"></a> [containers](#input\_containers) | Contenedores de blobs. | `set(string)` | `[]` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nombre global (3-24, alfanumérico). | `string` | n/a | yes |
| <a name="input_private_endpoint"></a> [private\_endpoint](#input\_private\_endpoint) | Private endpoint: subnet y zona DNS privada. null = sin private endpoint. | <pre>object({<br/>    subnet_id   = string<br/>    dns_zone_id = string<br/>  })</pre> | `null` | no |
| <a name="input_replication"></a> [replication](#input\_replication) | LRS \| ZRS \| GRS \| GZRS. | `string` | `"ZRS"` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID de la cuenta. |
| <a name="output_name"></a> [name](#output\_name) | Nombre. |
<!-- END_TF_DOCS -->

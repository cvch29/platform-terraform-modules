# network

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_address_space"></a> [address\_space](#input\_address\_space) | Rangos CIDR de la VNet. | `list(string)` | n/a | yes |
| <a name="input_dns_servers"></a> [dns\_servers](#input\_dns\_servers) | Servidores DNS. Vacío = DNS de Azure. | `list(string)` | `[]` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_peerings"></a> [peerings](#input\_peerings) | VNets remotas por nombre (ID). El peering inverso se crea del otro lado. | `map(string)` | `{}` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | Subnets por nombre. delegation: servicio (ej. Microsoft.DBforPostgreSQL/flexibleServers); rules: reglas del NSG. | <pre>map(object({<br/>    address_prefix          = string<br/>    delegation              = optional(string)<br/>    default_outbound_access = optional(bool, false)<br/>    rules = optional(map(object({<br/>      priority    = number<br/>      direction   = optional(string, "Inbound")<br/>      access      = optional(string, "Allow")<br/>      protocol    = optional(string, "Tcp")<br/>      source      = string<br/>      destination = optional(string, "VirtualNetwork")<br/>      ports       = list(string)<br/>    })), {})<br/>  }))</pre> | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID de la VNet. |
| <a name="output_name"></a> [name](#output\_name) | Nombre de la VNet. |
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | ID de cada subnet. |
<!-- END_TF_DOCS -->

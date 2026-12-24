# aks

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_admin_group_object_ids"></a> [admin\_group\_object\_ids](#input\_admin\_group\_object\_ids) | Grupos de Entra ID administradores del clúster (al menos uno: no hay cuentas locales). | `list(string)` | n/a | yes |
| <a name="input_api_authorized_ip_ranges"></a> [api\_authorized\_ip\_ranges](#input\_api\_authorized\_ip\_ranges) | CIDR con acceso al API server público. Vacío = cualquiera (con Entra ID). | `list(string)` | `[]` | no |
| <a name="input_app_routing_enabled"></a> [app\_routing\_enabled](#input\_app\_routing\_enabled) | NGINX administrado (Application Routing), para servicios con traffic.provider nginx. | `bool` | `false` | no |
| <a name="input_container_registry_id"></a> [container\_registry\_id](#input\_container\_registry\_id) | ACR del que descargan los nodos. null = no otorgar AcrPull. | `string` | `null` | no |
| <a name="input_kubernetes_version"></a> [kubernetes\_version](#input\_kubernetes\_version) | Versión al crear el clúster. null = la predeterminada de AKS. | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Región de Azure. | `string` | n/a | yes |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Workspace al que se envían los logs de diagnóstico. null = sin diagnóstico. | `string` | `null` | no |
| <a name="input_maintenance"></a> [maintenance](#input\_maintenance) | Ventana semanal de actualizaciones (4 horas). | <pre>object({<br/>    day        = optional(string, "Sunday")<br/>    start_time = optional(string, "02:00")<br/>    utc_offset = optional(string, "-05:00")<br/>  })</pre> | `{}` | no |
| <a name="input_max_pods"></a> [max\_pods](#input\_max\_pods) | Pods por nodo. | `number` | `110` | no |
| <a name="input_name"></a> [name](#input\_name) | Nombre del recurso. | `string` | n/a | yes |
| <a name="input_network_policy"></a> [network\_policy](#input\_network\_policy) | calico \| cilium \| azure. | `string` | `"calico"` | no |
| <a name="input_node_pools"></a> [node\_pools](#input\_node\_pools) | Node pools de usuario por nombre (minúsculas, hasta 9 caracteres). | <pre>map(object({<br/>    vm_size         = string<br/>    min             = number<br/>    max             = number<br/>    spot            = optional(bool, false)<br/>    labels          = optional(map(string), {})<br/>    taints          = optional(list(string), [])<br/>    os_disk_size_gb = optional(number)<br/>  }))</pre> | n/a | yes |
| <a name="input_pod_cidr"></a> [pod\_cidr](#input\_pod\_cidr) | CIDR de pods (overlay). | `string` | `"192.168.0.0/16"` | no |
| <a name="input_private_cluster_enabled"></a> [private\_cluster\_enabled](#input\_private\_cluster\_enabled) | API server privado (requiere runners propios en la VNet). | `bool` | `false` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group existente. | `string` | n/a | yes |
| <a name="input_service_cidr"></a> [service\_cidr](#input\_service\_cidr) | CIDR de Services. | `string` | `"172.16.0.0/16"` | no |
| <a name="input_sku_tier"></a> [sku\_tier](#input\_sku\_tier) | Free \| Standard (SLA) \| Premium (LTS). | `string` | `"Standard"` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet de los nodos. | `string` | n/a | yes |
| <a name="input_system_pool"></a> [system\_pool](#input\_system\_pool) | Node pool de sistema. os\_disk\_size\_gb null = el predeterminado de AKS (128 GB). | <pre>object({<br/>    vm_size         = string<br/>    min             = number<br/>    max             = number<br/>    os_disk_size_gb = optional(number)<br/>  })</pre> | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Etiquetas. | `map(string)` | `{}` | no |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | Tenant de Entra ID. | `string` | n/a | yes |
| <a name="input_zones"></a> [zones](#input\_zones) | Zonas de disponibilidad. | `list(string)` | <pre>[<br/>  "1",<br/>  "2",<br/>  "3"<br/>]</pre> | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID del clúster. |
| <a name="output_name"></a> [name](#output\_name) | Nombre. |
| <a name="output_node_resource_group"></a> [node\_resource\_group](#output\_node\_resource\_group) | Resource group de los nodos. |
| <a name="output_oidc_issuer_url"></a> [oidc\_issuer\_url](#output\_oidc\_issuer\_url) | Emisor OIDC (workload identity). |
<!-- END_TF_DOCS -->

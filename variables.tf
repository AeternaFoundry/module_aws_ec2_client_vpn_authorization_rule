variable "ec2_client_vpn_authorization_rules" {
  description = <<EOT
Map of ec2_client_vpn_authorization_rules, attributes below
Required:
    - client_vpn_endpoint_id
    - target_network_cidr
Optional:
    - access_group_id
    - authorize_all_groups
    - description
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    client_vpn_endpoint_id = string
    target_network_cidr    = string
    access_group_id        = optional(string)
    authorize_all_groups   = optional(bool)
    description            = optional(string)
    region                 = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.ec2_client_vpn_authorization_rules : (
        v.access_group_id == null || (!strcontains(v.access_group_id, ","))
      )
    ])
    error_message = "must not contain any of: ,"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


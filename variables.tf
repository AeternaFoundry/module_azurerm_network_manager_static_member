variable "network_manager_static_members" {
  description = <<EOT
Map of network_manager_static_members, attributes below
Required:
    - name
    - network_group_id
    - target_virtual_network_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                      = string
    network_group_id          = string
    target_virtual_network_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_static_members : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


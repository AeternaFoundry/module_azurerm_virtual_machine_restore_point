variable "virtual_machine_restore_points" {
  description = <<EOT
Map of virtual_machine_restore_points, attributes below
Required:
    - name
    - virtual_machine_restore_point_collection_id
Optional:
    - crash_consistency_mode_enabled
    - excluded_disks
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                                        = string
    virtual_machine_restore_point_collection_id = string
    crash_consistency_mode_enabled              = optional(bool)
    excluded_disks                              = optional(set(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_restore_points : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_restore_point_collection_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_restore_points : (
        v.excluded_disks == null || (alltrue([for x in v.excluded_disks : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}


variable "ai_foundries" {
  description = <<EOT
Map of ai_foundries, attributes below
Required:
    - key_vault_id
    - location
    - name
    - resource_group_name
    - storage_account_id
    - identity (block):
        - identity_ids (optional)
        - type (required)
Optional:
    - application_insights_id
    - container_registry_id
    - description
    - friendly_name
    - high_business_impact_enabled
    - primary_user_assigned_identity
    - public_network_access
    - tags
    - encryption (block):
        - key_id (required)
        - key_vault_id (required)
        - user_assigned_identity_id (optional)
    - managed_network (block):
        - isolation_mode (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    key_vault_id                   = string
    location                       = string
    name                           = string
    resource_group_name            = string
    storage_account_id             = string
    application_insights_id        = optional(string)
    container_registry_id          = optional(string)
    description                    = optional(string)
    friendly_name                  = optional(string)
    high_business_impact_enabled   = optional(bool)
    primary_user_assigned_identity = optional(string)
    public_network_access          = optional(string)
    tags                           = optional(map(string))
    identity = object({
      identity_ids = optional(set(string))
      type         = string
    })
    encryption = optional(object({
      key_id                    = string
      key_vault_id              = string
      user_assigned_identity_id = optional(string)
    }))
    managed_network = optional(object({
      isolation_mode = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        can(regex("^[a-zA-Z0-9][\\w-]{2,32}$", v.name))
      )
    ])
    error_message = "[from validate.WorkspaceName: must match ^[a-zA-Z0-9][\\w-]{2,32}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        can(regex("^(/[^/]+/[^/]+)+$", v.key_vault_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        contains(["UserAssigned", "SystemAssigned", "SystemAssigned, UserAssigned"], v.identity.type)
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\", \"SystemAssigned, UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.encryption == null || (v.encryption.user_assigned_identity_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.encryption.user_assigned_identity_id))))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.application_insights_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.application_insights_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.container_registry_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.container_registry_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.managed_network == null || (v.managed_network.isolation_mode == null || (contains(["AllowInternetOutbound", "AllowOnlyApprovedOutbound", "Disabled"], v.managed_network.isolation_mode)))
      )
    ])
    error_message = "must be one of: \"AllowInternetOutbound\", \"AllowOnlyApprovedOutbound\", \"Disabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.primary_user_assigned_identity == null || (can(regex("^(/[^/]+/[^/]+)+$", v.primary_user_assigned_identity)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.public_network_access == null || (contains(["Disabled", "Enabled"], v.public_network_access))
      )
    ])
    error_message = "must be one of: \"Disabled\", \"Enabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.friendly_name == null || (length(v.friendly_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.ai_foundries : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 8 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


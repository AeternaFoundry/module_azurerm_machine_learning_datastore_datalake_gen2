variable "machine_learning_datastore_datalake_gen2s" {
  description = <<EOT
Map of machine_learning_datastore_datalake_gen2s, attributes below
Required:
    - name
    - storage_container_id
    - workspace_id
Optional:
    - authority_url
    - client_id
    - client_secret
    - client_secret_key_vault_id (with client_secret_key_vault_secret_name, reads client_secret from Key Vault instead)
    - client_secret_key_vault_secret_name (with client_secret_key_vault_id, reads client_secret from Key Vault instead)
    - description
    - service_data_identity
    - tags
    - tenant_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                = string
    storage_container_id                = string
    workspace_id                        = string
    authority_url                       = optional(string)
    client_id                           = optional(string)
    client_secret                       = optional(string)
    client_secret_key_vault_id          = optional(string)
    client_secret_key_vault_secret_name = optional(string)
    description                         = optional(string)
    service_data_identity               = optional(string)
    tags                                = optional(map(string))
    tenant_id                           = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        (v.client_secret_key_vault_id == null) == (v.client_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both client_secret_key_vault_id and client_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9\\-_]{0,254}$", v.name))
      )
    ])
    error_message = "must be between 1 and 255 characters, and may only include alphanumeric characters and '-'"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_container_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        v.tenant_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.tenant_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        v.client_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.client_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        v.client_secret == null || (length(v.client_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        v.service_data_identity == null || (contains(["None", "WorkspaceSystemAssignedIdentity", "WorkspaceUserAssignedIdentity"], v.service_data_identity))
      )
    ])
    error_message = "must be one of: \"None\", \"WorkspaceSystemAssignedIdentity\", \"WorkspaceUserAssignedIdentity\""
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        v.authority_url == null || (length(v.authority_url) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_datalake_gen2s : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


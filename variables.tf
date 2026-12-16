variable "cosmosdb_sql_dedicated_gateways" {
  description = <<EOT
Map of cosmosdb_sql_dedicated_gateways, attributes below
Required:
    - cosmosdb_account_id
    - instance_count
    - instance_size
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cosmosdb_account_id = string
    instance_count      = number
    instance_size       = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_dedicated_gateways : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cosmosdb_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_dedicated_gateways : (
        contains(["Cosmos.D8s", "Cosmos.D4s", "Cosmos.D16s"], v.instance_size)
      )
    ])
    error_message = "must be one of: \"Cosmos.D8s\", \"Cosmos.D4s\", \"Cosmos.D16s\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_dedicated_gateways : (
        v.instance_count >= 1 && v.instance_count <= 5
      )
    ])
    error_message = "must be between 1 and 5"
  }
}


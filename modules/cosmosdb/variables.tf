variable "name" {
  description = "Cosmos DB account name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "kind" {
  description = "Cosmos DB account kind (GlobalDocumentDB, MongoDB, Parse)"
  type        = string
  default     = "GlobalDocumentDB"
}

variable "consistency_level" {
  description = "Default consistency level"
  type        = string
  default     = "Session"
}

variable "max_interval_in_seconds" {
  description = "Max interval in seconds (BoundedStaleness only)"
  type        = number
  default     = 5
}

variable "max_staleness_prefix" {
  description = "Max staleness prefix (BoundedStaleness only)"
  type        = number
  default     = 100
}

variable "public_network_access_enabled" {
  description = "Allow public network access"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}

variable "sql_databases" {
  description = "SQL API databases to create"
  type = list(object({
    name = string
  }))
  default = []
}

variable "sql_containers" {
  description = "SQL API containers to create"
  type = list(object({
    name               = string
    database_name      = string
    partition_key_path = string
  }))
  default = []
}

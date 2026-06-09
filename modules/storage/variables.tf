variable "name" {
  description = "Storage account name"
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

variable "account_tier" {
  description = "Account tier"
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Replication type"
  type        = string
  default     = "LRS"
}

variable "public_network_access_enabled" {
  description = "Allow public access"
  type        = bool
  default     = false
}

variable "cross_tenant_replication_enabled" {
  description = "Allow cross-tenant replication"
  type        = bool
  default     = false
}

variable "network_acls" {
  description = "Network ACLs"
  type = object({
    default_action = string
    bypass         = optional(set(string), ["AzureServices"])
    ip_rules       = optional(list(string), [])
  })
  default = null
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}

variable "containers" {
  description = "Blob containers to create"
  type = list(object({
    name                  = string
    container_access_type = string
  }))
  default = []
}


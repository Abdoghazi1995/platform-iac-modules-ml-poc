variable "name" {
  description = "Key vault name"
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

variable "tenant_id" {
  description = "Azure AD tenant ID for the Key Vault"
  type        = string
}

variable "sku_name" {
  description = "SKU name"
  type        = string
  default     = "standard"
}

variable "public_network_access_enabled" {
  description = "Allow public access"
  type        = bool
  default     = false
}

variable "enable_rbac_authorization" {
  description = "Enable RBAC"
  type        = bool
  default     = true
}

variable "purge_protection_enabled" {
  description = "Enable purge protection"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}

variable "network_acls" {
  description = "Network ACLs"
  type = object({
    bypass         = optional(string, "AzureServices")
    default_action = string
    ip_rules       = optional(list(string), [])
  })
  default = null
}


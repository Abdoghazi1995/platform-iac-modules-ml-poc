variable "name" {
  description = "Search service name"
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

variable "sku_name" {
  description = "SKU name"
  type        = string
  default     = "standard"
}

variable "public_network_access_enabled" {
  description = "Allow public network access (default false for least exposure)"
  type        = bool
  default     = false
}

variable "semantic_search_sku" {
  description = "Semantic search SKU (free, standard)"
  type        = string
  default     = null
}

variable "identity_type" {
  description = "Managed identity type (null to disable)"
  type        = string
  default     = null
}

variable "authentication_failure_mode" {
  description = "Authentication failure mode (http401WithBearerChallenge or http403)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}
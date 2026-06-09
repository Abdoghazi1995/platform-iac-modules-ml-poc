variable "name" {
  description = "OpenAI account name"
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
  default     = "S0"
}

variable "public_network_access_enabled" {
  description = "Allow public access"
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
    default_action = string
    ip_rules       = optional(list(string), [])
  })
  default = null
}

variable "deployments" {
  description = "Model deployments"
  type = list(object({
    name          = string
    model_format  = string
    model_name    = string
    model_version = string
    sku_name      = string
    capacity      = number
  }))
  default = []
}


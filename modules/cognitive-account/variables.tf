variable "name" {
  description = "Cognitive account name"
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
  description = "Cognitive account kind (e.g. FormRecognizer, SpeechServices)"
  type        = string
}

variable "sku_name" {
  description = "SKU name"
  type        = string
}

variable "public_network_access_enabled" {
  description = "Allow public network access"
  type        = bool
  default     = false
}

variable "custom_subdomain_name" {
  description = "Custom subdomain name for the cognitive account"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}

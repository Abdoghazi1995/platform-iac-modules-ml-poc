variable "name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags for the resource group"
  type        = map(string)
  default     = {}
}

variable "subscription_id" {
  description = "Subscription ID (for multi-subscription deployments)"
  type        = string
  default     = ""
}


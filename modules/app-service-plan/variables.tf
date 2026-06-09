variable "name" {
  description = "App Service Plan name"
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
  default     = "P1v3"
}

variable "capacity" {
  description = "Number of instances"
  type        = number
  default     = 1
}
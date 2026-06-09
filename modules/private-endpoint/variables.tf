variable "name" {
  description = "Private endpoint name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the private endpoint"
  type        = string
}

variable "private_service_connection_name" {
  description = "Name of the private service connection"
  type        = string
}

variable "private_connection_resource_id" {
  description = "Resource ID of the target resource"
  type        = string
}

variable "subresource_names" {
  description = "Subresource names for the private endpoint"
  type        = list(string)
}

variable "custom_network_interface_name" {
  description = "Custom NIC name for the private endpoint"
  type        = string
  default     = null
}

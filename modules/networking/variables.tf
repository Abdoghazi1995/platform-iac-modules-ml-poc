variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "virtual_network_name" {
  description = "Virtual network name"
  type        = string
}

variable "address_space" {
  description = "Virtual network address space"
  type        = list(string)
}

variable "subnets" {
  description = "List of subnet configurations"
  type = list(object({
    name                              = string
    address_prefixes                  = list(string)
    private_endpoint_network_policies = string
    nsg_name                          = optional(string)
    delegation = optional(list(object({
      name                       = string
      service_delegation_name    = string
      service_delegation_actions = list(string)
    })), [])
  }))
  default = []
}

variable "route_table" {
  description = "Route table configuration"
  type = object({
    name                          = string
    disable_bgp_route_propagation = optional(bool, false)
    routes = list(object({
      name                   = string
      address_prefix         = string
      next_hop_type          = string
      next_hop_in_ip_address = optional(string)
    }))
  })
  default = null
}

variable "network_security_groups" {
  description = "Map of NSG configurations"
  type = map(object({
    name     = string
    location = optional(string)
    security_rules = optional(list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })), [])
  }))
  default = {}
}


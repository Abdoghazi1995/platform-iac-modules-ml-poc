resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_route_table" "this" {
  count                         = var.route_table != null ? 1 : 0
  name                          = var.route_table.name
  location                      = azurerm_resource_group.this.location
  resource_group_name           = azurerm_resource_group.this.name
  disable_bgp_route_propagation = var.route_table.disable_bgp_route_propagation

  dynamic "route" {
    for_each = var.route_table.routes
    content {
      name                   = route.value.name
      address_prefix         = route.value.address_prefix
      next_hop_type          = route.value.next_hop_type
      next_hop_in_ip_address = route.value.next_hop_in_ip_address
    }
  }
}

resource "azurerm_network_security_group" "this" {
  for_each            = var.network_security_groups
  name                = each.value.name
  location            = each.value.location != null ? each.value.location : azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name

  dynamic "security_rule" {
    for_each = each.value.security_rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }
}

resource "azurerm_virtual_network" "this" {
  name                = var.virtual_network_name
  address_space       = var.address_space
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azapi_resource" "subnet" {
  for_each  = { for s in var.subnets : s.name => s }
  type      = "Microsoft.Network/virtualNetworks/subnets@2024-01-01"
  name      = each.value.name
  parent_id = azurerm_virtual_network.this.id
  locks     = [azurerm_virtual_network.this.id]

  body = {
    properties = {
      addressPrefixes                = each.value.address_prefixes
      privateEndpointNetworkPolicies = each.value.private_endpoint_network_policies
      networkSecurityGroup = each.value.nsg_name != null ? {
        id = azurerm_network_security_group.this[each.value.nsg_name].id
      } : null
      delegations = length(each.value.delegation) > 0 ? [
        for d in each.value.delegation : {
          name = d.name
          properties = {
            serviceName = d.service_delegation_name
          }
        }
      ] : null
    }
  }
}

resource "azurerm_subnet_route_table_association" "this" {
  for_each       = var.route_table != null ? { for s in var.subnets : s.name => s } : {}
  subnet_id      = azapi_resource.subnet[each.key].id
  route_table_id = azurerm_route_table.this[0].id
}
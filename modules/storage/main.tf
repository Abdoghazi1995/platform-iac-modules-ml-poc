resource "azurerm_storage_account" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  public_network_access_enabled    = var.public_network_access_enabled
  allow_nested_items_to_be_public  = false
  cross_tenant_replication_enabled = var.cross_tenant_replication_enabled
  tags                             = var.tags

  dynamic "network_rules" {
    for_each = var.network_acls != null ? [var.network_acls] : []
    content {
      bypass         = network_rules.value.bypass
      default_action = network_rules.value.default_action
      ip_rules       = network_rules.value.ip_rules
    }
  }

  lifecycle {
    ignore_changes = [network_rules[0].ip_rules]
  }
}

resource "azurerm_storage_container" "this" {
  for_each              = { for c in var.containers : c.name => c }
  name                  = each.value.name
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = each.value.container_access_type
}
resource "azurerm_cognitive_account" "this" {
  name                          = var.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  kind                          = "OpenAI"
  sku_name                      = var.sku_name
  public_network_access_enabled = var.public_network_access_enabled
  custom_subdomain_name         = var.name
  tags                          = var.tags

  dynamic "network_acls" {
    for_each = var.network_acls != null ? [var.network_acls] : []
    content {
      default_action = network_acls.value.default_action
      ip_rules       = network_acls.value.ip_rules
    }
  }
}

resource "azurerm_cognitive_deployment" "this" {
  for_each               = { for d in var.deployments : d.name => d }
  name                   = each.value.name
  cognitive_account_id   = azurerm_cognitive_account.this.id
  version_upgrade_option = "NoAutoUpgrade"
  scale {
    type     = "Standard"
    capacity = each.value.capacity
  }
  model {
    format  = each.value.model_format
    name    = each.value.model_name
    version = each.value.model_version
  }
}
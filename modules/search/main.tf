resource "azurerm_search_service" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku_name

  public_network_access_enabled = var.public_network_access_enabled
  semantic_search_sku           = var.semantic_search_sku
  authentication_failure_mode   = var.authentication_failure_mode

  dynamic "identity" {
    for_each = var.identity_type != null ? [var.identity_type] : []
    content {
      type = identity.value
    }
  }

  tags = var.tags
}

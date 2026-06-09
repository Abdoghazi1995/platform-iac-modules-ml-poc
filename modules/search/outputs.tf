output "id" {
  description = "Search service ID"
  value       = azurerm_search_service.this.id
}

output "endpoint" {
  description = "Search service endpoint"
  value       = "https://${azurerm_search_service.this.name}.search.windows.net"
}

output "primary_key" {
  description = "Search service admin key"
  value       = azurerm_search_service.this.primary_key
  sensitive   = true
}
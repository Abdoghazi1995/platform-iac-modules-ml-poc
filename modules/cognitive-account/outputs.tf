output "id" {
  description = "Cognitive account ID"
  value       = azurerm_cognitive_account.this.id
}

output "endpoint" {
  description = "Cognitive account endpoint"
  value       = azurerm_cognitive_account.this.endpoint
}

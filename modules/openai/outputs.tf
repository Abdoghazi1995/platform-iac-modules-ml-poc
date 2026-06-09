output "id" {
  description = "OpenAI account ID"
  value       = azurerm_cognitive_account.this.id
}

output "endpoint" {
  description = "OpenAI endpoint"
  value       = azurerm_cognitive_account.this.endpoint
}
output "id" {
  description = "App service ID"
  value       = azurerm_linux_web_app.this.id
}

output "name" {
  description = "App service name"
  value       = azurerm_linux_web_app.this.name
}

output "default_hostname" {
  description = "Default hostname"
  value       = azurerm_linux_web_app.this.default_hostname
}

output "identity_principal_id" {
  description = "Principal ID of managed identity"
  value       = azurerm_linux_web_app.this.identity[0].principal_id
}

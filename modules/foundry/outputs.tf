output "id" {
  description = "AI Foundry workspace ID"
  value       = azurerm_machine_learning_workspace.this.id
}

output "name" {
  description = "AI Foundry workspace name"
  value       = azurerm_machine_learning_workspace.this.name
}

output "identity_principal_id" {
  description = "System-assigned managed identity principal ID"
  value       = azurerm_machine_learning_workspace.this.identity[0].principal_id
}

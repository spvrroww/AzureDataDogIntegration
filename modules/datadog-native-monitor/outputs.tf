output "monitor_id" {
  description = "Resource ID of the Datadog monitor."
  value       = azurerm_datadog_monitor.this.id
}

output "monitor_name" {
  description = "Name of the Datadog monitor."
  value       = azurerm_datadog_monitor.this.name
}

output "managed_identity_principal_id" {
  description = "Principal ID of the system-assigned managed identity. Monitoring Reader is assigned to this by the Datadog resource provider."
  value       = azurerm_datadog_monitor.this.identity[0].principal_id
}

output "managed_identity_tenant_id" {
  description = "Tenant ID of the system-assigned managed identity."
  value       = azurerm_datadog_monitor.this.identity[0].tenant_id
}

output "resource_group_name" {
  description = "Resource group containing the monitor."
  value       = azurerm_resource_group.datadog.name
}

output "monitor_id" {
  value = module.datadog_native.monitor_id
}

output "managed_identity_principal_id" {
  description = "Managed identity principal that holds Monitoring Reader -- no secret involved."
  value       = module.datadog_native.managed_identity_principal_id
}

# Non-secret STAGING configuration consumed by the pipeline (-var-file).
# Secrets come from Key Vault at runtime. Never put keys in this file.

monitor_name        = "datadog-monitor-staging"
resource_group_name = "rg-datadog-monitoring-staging"
location            = "eastus"

sku_name = "Linked"

user_name  = "Platform Team"
user_email = "platform@example.com"

register_resource_provider = true

metric_tag_filters = [
  {
    name   = "Environment"
    value  = "Staging"
    action = "Include"
  },
]

log_tag_filters = []

subscription_log_enabled = true
resource_log_enabled     = true

tags = {
  managed_by = "terraform"
  purpose    = "datadog-monitoring"
  env        = "staging"
}

# Non-secret DEV configuration consumed by the pipeline (-var-file).
# Secrets come from Key Vault at runtime. Never put keys in this file.

monitor_name        = "datadog-monitor-dev"
resource_group_name = "rg-datadog-monitoring-dev"
location            = "eastus"

sku_name = "Linked"

user_name  = "Platform Team"
user_email = "platform@example.com"

register_resource_provider = true

metric_tag_filters = [
  {
    name   = "Environment"
    value  = "Dev"
    action = "Include"
  },
]

log_tag_filters = []

# Dev: subscription activity logs only, skip per-resource logs to reduce noise.
subscription_log_enabled = true
resource_log_enabled     = false

tags = {
  managed_by = "terraform"
  purpose    = "datadog-monitoring"
  env        = "dev"
}
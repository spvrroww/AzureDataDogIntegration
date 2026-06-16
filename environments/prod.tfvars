# Non-secret PROD configuration consumed by the pipeline (-var-file).
# Secrets (datadog_api_key / datadog_app_key) are NOT here -- the pipeline
# fetches them from Key Vault at runtime. Never put keys in this file.

monitor_name        = "datadog-monitor-prod"
resource_group_name = "rg-datadog-monitoring-prod"
location            = "eastus"

# "Linked" links to an existing Datadog org. For a marketplace-billed plan, set
# the plan ID available in your region's Azure Marketplace instead.
sku_name = "Linked"

user_name  = "Platform Team"
user_email = "platform@example.com"

# Register Microsoft.Datadog on the subscription (needs subscription-level
# rights). Set false if already registered or registered out-of-band.
register_resource_provider = true

metric_tag_filters = [
  {
    name   = "Environment"
    value  = "Production"
    action = "Include"
  },
]

log_tag_filters = []

subscription_log_enabled = true
resource_log_enabled     = true

tags = {
  managed_by = "terraform"
  purpose    = "datadog-monitoring"
  env        = "prod"
}

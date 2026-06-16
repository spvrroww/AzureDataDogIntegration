# =============================================================================
# Root module: Azure-native Datadog integration (Microsoft.Datadog/monitors).
#
# Authenticates to Azure with a system-assigned managed identity -- no client
# secret. Datadog billing flows through the Azure invoice. Tag rules control
# which resources emit metrics/logs.
# =============================================================================

module "datadog_native" {
  source = "./modules/datadog-native-monitor"

  monitor_name        = var.monitor_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_name            = var.sku_name

  datadog_api_key = var.datadog_api_key
  datadog_app_key = var.datadog_app_key

  user_name  = var.user_name
  user_email = var.user_email

  register_resource_provider = var.register_resource_provider

  metric_tag_filters       = var.metric_tag_filters
  log_tag_filters          = var.log_tag_filters
  subscription_log_enabled = var.subscription_log_enabled
  resource_log_enabled     = var.resource_log_enabled

  tags = var.tags
}

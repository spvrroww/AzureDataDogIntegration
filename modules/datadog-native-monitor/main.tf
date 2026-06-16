# =============================================================================
# Module: datadog-native-monitor
# Azure-native Datadog integration via the Microsoft.Datadog resource provider.
#
# Unlike the app-registration method, this creates a billed Azure resource
# (Microsoft.Datadog/monitors) that authenticates to Azure using a
# System-Assigned Managed Identity -- no client secret to manage or rotate.
# Datadog billing flows through your Azure invoice.
#
# Tag rules control which resources send metrics/logs to Datadog.
# =============================================================================


# The Microsoft.Datadog resource provider must be registered on the
# subscription before a monitor can be created. The azurerm_datadog_monitor
# resource does NOT do this automatically (known provider limitation), so we
# register it explicitly and depend on it.
resource "azurerm_resource_provider_registration" "datadog" {
  count = var.register_resource_provider ? 1 : 0
  name  = "Microsoft.Datadog"
}

resource "azurerm_resource_group" "datadog" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_datadog_monitor" "this" {
  name                = var.monitor_name
  resource_group_name = azurerm_resource_group.datadog.name
  location            = azurerm_resource_group.datadog.location
  sku_name            = var.sku_name
  tags                = var.tags

  datadog_organization {
    api_key         = var.datadog_api_key
    application_key  = var.datadog_app_key
    redirect_uri     = var.redirect_uri
  }

  user {
    name  = var.user_name
    email = var.user_email
  }

  # System-assigned managed identity: Azure manages this credential's
  # lifecycle. Monitoring Reader is assigned to it automatically by the
  # Datadog resource provider when subscriptions are linked.
  identity {
    type = "SystemAssigned"
  }

  depends_on = [azurerm_resource_provider_registration.datadog]
}

# Tag rules: control which resources emit metrics and logs to Datadog.
resource "azurerm_datadog_monitor_tag_rule" "this" {
  datadog_monitor_id = azurerm_datadog_monitor.this.id

  # Metric collection filter. Include/Exclude by resource tag.
  dynamic "metric" {
    for_each = var.metric_tag_filters
    content {
      filter {
        name   = metric.value.name
        value  = metric.value.value
        action = metric.value.action
      }
    }
  }

  # Log collection toggles.
  log {
    subscription_log_enabled = var.subscription_log_enabled
    resource_log_enabled     = var.resource_log_enabled

    dynamic "filter" {
      for_each = var.log_tag_filters
      content {
        name   = filter.value.name
        value  = filter.value.value
        action = filter.value.action
      }
    }
  }
}

# Optional: Single Sign-On configuration (Entra ID).
resource "azurerm_datadog_monitor_sso_configuration" "this" {
  count                      = var.enable_sso ? 1 : 0
  datadog_monitor_id         = azurerm_datadog_monitor.this.id
  single_sign_on     = "Enable"
  enterprise_application_id  = var.sso_enterprise_application_id
}

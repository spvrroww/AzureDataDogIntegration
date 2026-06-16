# ---- Datadog organization credentials --------------------------------------
# These link the Azure monitor resource to your Datadog org on first creation.
# Note: auth to AZURE uses the managed identity (no secret); these keys are
# only the Datadog-side org linkage.

variable "datadog_api_key" {
  description = "Datadog API key for linking the org."
  type        = string
  sensitive   = true
}

variable "datadog_app_key" {
  description = "Datadog application key for linking the org."
  type        = string
  sensitive   = true
}

variable "redirect_uri" {
  description = "Redirect URI for the Datadog org link flow."
  type        = string
  default     = "https://portal.azure.com/TokenAuthorize"
}

# ---- Monitor resource -------------------------------------------------------

variable "monitor_name" {
  description = "Name of the Datadog monitor resource."
  type        = string
  default     = "datadog-monitor"
}

variable "resource_group_name" {
  description = "Resource group to hold the Datadog monitor resource."
  type        = string
  default     = "rg-datadog-monitoring"
}

variable "location" {
  description = "Azure region for the resource group and monitor."
  type        = string
}

variable "sku_name" {
  description = "SKU/plan name. 'Linked' links to an existing Datadog org; marketplace plan IDs create a billed plan. Confirm available values in the Azure Marketplace for your region."
  type        = string
  default     = "Linked"
}

variable "user_name" {
  description = "Name of the user associated with the Datadog monitor."
  type        = string
}

variable "user_email" {
  description = "Email of the user associated with the Datadog monitor."
  type        = string
}

variable "tags" {
  description = "Tags applied to the resource group and monitor."
  type        = map(string)
  default     = {}
}

# ---- Resource provider registration ----------------------------------------

variable "register_resource_provider" {
  description = "Register the Microsoft.Datadog provider on the subscription. The monitor resource does NOT do this automatically. Set false if already registered or if you lack permission (register it separately)."
  type        = bool
  default     = true
}

# ---- Tag rules --------------------------------------------------------------

variable "metric_tag_filters" {
  description = "List of metric tag filters. Each: {name, value, action} where action is Include or Exclude."
  type = list(object({
    name   = string
    value  = string
    action = string
  }))
  default = []
}

variable "log_tag_filters" {
  description = "List of resource-log tag filters. Each: {name, value, action}."
  type = list(object({
    name   = string
    value  = string
    action = string
  }))
  default = []
}

variable "subscription_log_enabled" {
  description = "Send subscription-level (Azure activity) logs to Datadog."
  type        = bool
  default     = true
}

variable "resource_log_enabled" {
  description = "Send Azure resource diagnostic logs to Datadog."
  type        = bool
  default     = true
}

# ---- SSO (optional) ---------------------------------------------------------

variable "enable_sso" {
  description = "Configure single sign-on from Azure to Datadog via Entra ID."
  type        = bool
  default     = false
}

variable "sso_enterprise_application_id" {
  description = "Object ID of the Entra ID enterprise application used for SSO. Required when enable_sso = true."
  type        = string
  default     = null
}

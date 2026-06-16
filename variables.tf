variable "datadog_api_key" {
  type      = string
  sensitive = true
}

variable "datadog_app_key" {
  type      = string
  sensitive = true
}

variable "monitor_name" {
  type    = string
  default = "datadog-monitor"
}

variable "resource_group_name" {
  type    = string
  default = "rg-datadog-monitoring"
}

variable "location" {
  type = string
}

variable "sku_name" {
  type    = string
  default = "Linked"
}

variable "user_name" {
  type = string
}

variable "user_email" {
  type = string
}

variable "register_resource_provider" {
  type    = bool
  default = true
}

variable "metric_tag_filters" {
  type = list(object({
    name   = string
    value  = string
    action = string
  }))
  default = []
}

variable "log_tag_filters" {
  type = list(object({
    name   = string
    value  = string
    action = string
  }))
  default = []
}

variable "subscription_log_enabled" {
  type    = bool
  default = true
}

variable "resource_log_enabled" {
  type    = bool
  default = true
}

variable "tags" {
  type    = map(string)
  default = {}
}

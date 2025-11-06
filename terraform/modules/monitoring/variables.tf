variable "log_analytics_workspace_name" {
  description = "The name of the Log Analytics workspace."
  type        = string
}

variable "log_analytics_workspace_location" {
  description = "The location of the Log Analytics workspace."
  type        = string
}

variable "monitoring_enabled" {
  description = "Enable or disable monitoring."
  type        = bool
  default     = true
}

variable "retention_in_days" {
  description = "The number of days to retain logs in the Log Analytics workspace."
  type        = number
  default     = 30
}

variable "workspace_sku" {
  description = "The SKU of the Log Analytics workspace."
  type        = string
  default     = "PerGB2018"
}
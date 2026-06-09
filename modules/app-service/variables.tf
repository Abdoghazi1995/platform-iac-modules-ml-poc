variable "name" {
  description = "App service name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "app_service_plan_id" {
  description = "App service plan ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for VNet integration"
  type        = string
  default     = null
}

variable "https_only" {
  description = "Force HTTPS"
  type        = bool
  default     = true
}

variable "identity" {
  description = "Managed identity type"
  type        = string
  default     = "SystemAssigned"
}

variable "app_settings" {
  description = "App settings"
  type        = map(string)
  default     = {}
}

variable "site_config" {
  description = "Site configuration"
  type = object({
    python_version                = optional(string, "3.10")
    app_command_line              = optional(string, "")
    minimum_tls_version           = optional(string, "1.2")
    vnet_route_all_enabled        = optional(bool, false)
    ip_restriction_default_action = optional(string, "Allow")
    ip_restrictions = optional(list(object({
      name        = string
      action      = optional(string, "Allow")
      priority    = optional(number, 65000)
      ip_address  = optional(string)
      service_tag = optional(string)
    })), [])
  })
  default = {}
}

variable "logs" {
  description = "App service diagnostic log settings"
  type = object({
    detailed_error_messages = optional(bool, false)
    failed_request_tracing  = optional(bool, false)
    application_logs = optional(object({
      file_system_level = optional(string, "Off")
    }), null)
    http_logs = optional(object({
      retention_in_days = optional(number, 0)
      retention_in_mb   = optional(number, 35)
    }), null)
  })
  default = null
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}

variable "auth_settings" {
  description = "Authentication settings (v2)"
  type = object({
    enabled          = bool
    default_provider = optional(string, "AzureActiveDirectory")
    require_auth     = optional(bool, true)
    token_store      = optional(bool, true)
    active_directory_v2 = optional(object({
      client_id                  = string
      tenant_auth_endpoint       = string
      client_secret_setting_name = optional(string)
      allowed_audiences          = optional(list(string), [])
      allowed_applications       = optional(list(string), [])
    }))
  })
  default = null
}

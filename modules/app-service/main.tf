resource "azurerm_linux_web_app" "this" {
  name                      = var.name
  resource_group_name       = var.resource_group_name
  location                  = var.location
  service_plan_id           = var.app_service_plan_id
  https_only                = var.https_only
  virtual_network_subnet_id = var.subnet_id

  identity {
    type = var.identity
  }

  site_config {
    application_stack {
      python_version = var.site_config.python_version
    }
    app_command_line              = var.site_config.app_command_line
    minimum_tls_version           = var.site_config.minimum_tls_version
    vnet_route_all_enabled        = var.site_config.vnet_route_all_enabled
    ip_restriction_default_action = var.site_config.ip_restriction_default_action

    dynamic "ip_restriction" {
      for_each = var.site_config.ip_restrictions
      content {
        name        = ip_restriction.value.name
        action      = ip_restriction.value.action
        priority    = ip_restriction.value.priority
        ip_address  = ip_restriction.value.ip_address
        service_tag = ip_restriction.value.service_tag
      }
    }
  }

  tags         = var.tags
  app_settings = var.app_settings

  dynamic "auth_settings_v2" {
    for_each = var.auth_settings != null ? [var.auth_settings] : []
    content {
      auth_enabled           = auth_settings_v2.value.enabled
      default_provider       = auth_settings_v2.value.default_provider
      require_authentication = auth_settings_v2.value.require_auth

      login {
        token_store_enabled = auth_settings_v2.value.token_store
      }

      dynamic "active_directory_v2" {
        for_each = auth_settings_v2.value.active_directory_v2 != null ? [auth_settings_v2.value.active_directory_v2] : []
        content {
          client_id                  = active_directory_v2.value.client_id
          tenant_auth_endpoint       = active_directory_v2.value.tenant_auth_endpoint
          client_secret_setting_name = active_directory_v2.value.client_secret_setting_name
          allowed_audiences          = active_directory_v2.value.allowed_audiences
          allowed_applications       = active_directory_v2.value.allowed_applications
        }
      }
    }
  }

  dynamic "logs" {
    for_each = var.logs != null ? [var.logs] : []
    content {
      detailed_error_messages = logs.value.detailed_error_messages
      failed_request_tracing  = logs.value.failed_request_tracing

      dynamic "application_logs" {
        for_each = logs.value.application_logs != null ? [logs.value.application_logs] : []
        content {
          file_system_level = application_logs.value.file_system_level
        }
      }

      dynamic "http_logs" {
        for_each = logs.value.http_logs != null ? [logs.value.http_logs] : []
        content {
          file_system {
            retention_in_days = http_logs.value.retention_in_days
            retention_in_mb   = http_logs.value.retention_in_mb
          }
        }
      }
    }
  }

  lifecycle {
    ignore_changes = [
      app_settings["WEBSITE_TIME_ZONE"],
      app_settings["AZURE_SEARCH_ENDPOINT"],
      auth_settings_v2,
      site_config[0].minimum_tls_version,
    ]
  }
}

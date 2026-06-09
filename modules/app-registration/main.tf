data "azuread_client_config" "current" {}

resource "azuread_application" "this" {
  display_name = var.display_name
  owners       = [data.azuread_client_config.current.object_id]

  optional_claims {
    id_token {
      name                  = "email"
      source                = null
      essential             = false
      additional_properties = []
    }
  }

  web {
    homepage_url  = var.homepage_url
    redirect_uris = var.redirect_uris
    implicit_grant {
      id_token_issuance_enabled = true
    }
  }

  lifecycle {
    ignore_changes = [owners, identifier_uris]
  }
}

resource "azuread_application_identifier_uri" "this" {
  application_id = azuread_application.this.id
  identifier_uri = "api://${azuread_application.this.client_id}"
  depends_on     = [azuread_application.this]
}

resource "azuread_application_password" "this" {
  application_id = "/applications/${azuread_application.this.object_id}"
  display_name   = var.app_password_display_name
  end_date       = var.password_end_date
  lifecycle { ignore_changes = all }
}

resource "azuread_service_principal" "this" {
  client_id                    = azuread_application.this.client_id
  owners                       = [data.azuread_client_config.current.object_id]
  app_role_assignment_required = var.app_role_assignment_required
  lifecycle { ignore_changes = [owners] }
}

resource "azuread_service_principal_password" "this" {
  service_principal_id = azuread_service_principal.this.id
  display_name         = var.sp_password_display_name
  end_date             = var.password_end_date
  lifecycle { ignore_changes = all }
}

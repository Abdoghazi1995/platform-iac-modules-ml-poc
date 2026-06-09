variable "display_name" {
  description = "Display name for the Azure AD application"
  type        = string
}

variable "homepage_url" {
  description = "Homepage URL for the application"
  type        = string
}

variable "redirect_uris" {
  description = "Redirect URIs for the application"
  type        = list(string)
}

variable "app_password_display_name" {
  description = "Display name for the application password"
  type        = string
}

variable "sp_password_display_name" {
  description = "Display name for the service principal password"
  type        = string
}

variable "password_end_date" {
  description = "End date for the passwords (RFC3339 format)"
  type        = string
}

variable "app_role_assignment_required" {
  description = "Whether app role assignment is required for the service principal"
  type        = bool
  default     = false
}

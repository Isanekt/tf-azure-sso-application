variable "application_name" {
  description = "The name of the application"
  type        = string
}

variable "do_grant_permissions_on_create" {
  description = "Used to conditionally create MS Graph permissions which needs GA permissions or Directory.ReadWrite.All when using service principal"
  type        = bool
  default     = false
}

variable "identifier_uris" {
  description = "A list of URIs that identify the application within your directory"
  type        = list(string)
  default     = []
}

variable "optional_id_token_claims" {
  description = "List of additional claims to include in id_token. Each object can contain: name (string), essential (bool, optional), additional_properties (list(string), optional), source (string, optional)"
  type = list(object({
    name                  = string
    essential             = optional(bool, false)
    additional_properties = optional(list(string), [])
    source                = optional(string, null)
  }))
  default = []
}

variable "is_groups_claims_in_id_token" {
  description = "Backward-compat: when true, adds 'groups' claim to id_token (kept for compatibility). If using optional_id_token_claims, consider setting false and adding 'groups' to the list"
  type        = bool
  default     = false
}

variable "access_token_issuance_enabled" {
  description = "Whether access token issuance is enabled"
  type        = bool
  default     = false
}

variable "msgraph_delegated_permissions" {
  description = "A list of Microsoft Graph delegated permissions to assign to the application"
  type        = list(string)
  default     = []
}

variable "msgraph_application_permissions" {
  description = "A list of Microsoft Graph application permissions to assign to the application"
  type        = list(string)
  default     = []
}

variable "id_token_issuance_enabled" {
  description = "Whether ID token issuance is enabled"
  type        = bool
  default     = false
}

variable "sign_in_audience" {
  description = "The Microsoft account types that are supported for the current application. Must be one of `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`"
  type        = string
  default     = "AzureADMyOrg"
}

variable "web_homepage_url" {
  description = "Landing page URL for the application. This is the URL where users are redirected after signing in"
  type        = string
  default     = null
}

variable "app_owners" {
  description = "List of user emails (UPN) who should be owners of the application and service principal"
  type        = list(string)
}

variable "app_roles" {
  description = "List of application roles to create. Each role can have assigned groups and users"
  type = list(object({
    name            = string
    description     = string
    assigned_groups = optional(list(string), [])
    assigned_users  = optional(list(string), [])
  }))
}

variable "description" {
  description = "A description of the service principal provided for internal end-users"
  type        = string
  default     = null
}

variable "password_end_date" {
  description = "The relative duration or RFC3339 rotation timestamp after which the password expires"
  type        = string
  default     = null
}

variable "password_rotation_in_years" {
  description = "Number of years to add to the base timestamp to configure the password rotation timestamp. Conflicts with password_end_date and either one is specified and not both"
  type        = number
  default     = 2
}

variable "password_rotation_in_days" {
  description = "Number of days to add to the base timestamp to configure the rotation timestamp. When the current time has passed the rotation timestamp, the resource will trigger recreation. Conflicts with `password_end_date`, `password_rotation_in_years` and either one must be specified, not all"
  type        = number
  default     = null
}

variable "enable_service_principal_certificate" {
  description = "Whether to manage a certificate associated with the service principal within Azure Active Directory"
  type        = bool
  default     = false
}

variable "certificate_encoding" {
  description = "Specifies the encoding used for the supplied certificate data. Must be one of `pem`, `base64` or `hex`"
  type        = string
  default     = "pem"
}

variable "key_id" {
  description = "A UUID used to uniquely identify this certificate. If not specified a UUID will be automatically generated"
  type        = string
  default     = null
}

variable "certificate_type" {
  description = "The type of key/certificate. Must be one of AsymmetricX509Cert or Symmetric"
  type        = string
  default     = "AsymmetricX509Cert"
}

variable "certificate_path" {
  description = "The path to the certificate file for this service principal"
  type        = string
  default     = ""
}

variable "redirect_urls" {
  description = "A list of redirect URIs for the application"
  type        = list(string)
}

variable "single_page_application" {
  description = "Whether the application is a single page application (SPA)"
  type        = bool
  default     = false
}

# oidc-application  

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.1.9 |
| <a name="requirement_azuread"></a> [azuread](#requirement\_azuread) | >= 2.30.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 3.28.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.1.0 |
| <a name="requirement_time"></a> [time](#requirement\_time) | >= 0.7.1 |
## Usage
Basic usage of this module is as follows:
```hcl
module "oidc-application" 
{
  source = "github.com/Isanekt/tf-azure-sso-application?ref=main"
  

  # Required variables
  app_owners = []
  app_roles = [
    {
      name        = "Role"
      description = "Role Description"
      assigned_groups = []
      assigned_users  = []
    },
  ]
  application_name = ""
  redirect_urls = []
  

  # Optional variables
  access_token_issuance_enabled  = false
  certificate_encoding  = "pem"
  certificate_path  = ""
  certificate_type  = "AsymmetricX509Cert"
  description  = null
  do_grant_permissions_on_create  = false
  enable_service_principal_certificate  = false
  id_token_issuance_enabled  = false
  identifier_uris  = []
  is_groups_claims_in_id_token  = false
  key_id  = null
  msgraph_application_permissions  = []
  msgraph_delegated_permissions  = []
  optional_id_token_claims  = []
  password_end_date  = null
  password_rotation_in_days  = null
  password_rotation_in_years  = 2
  sign_in_audience  = "AzureADMyOrg"
  single_page_application  = false
  web_homepage_url  = null
}
```
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_app_owners"></a> [app\_owners](#input\_app\_owners) | List of user emails (UPN) who should be owners of the application and service principal | `list(string)` | n/a | yes |
| <a name="input_app_roles"></a> [app\_roles](#input\_app\_roles) | List of application roles to create. Each role can have assigned groups and users | <pre>list(object({<br/>    name            = string<br/>    description     = string<br/>    assigned_groups = optional(list(string), [])<br/>    assigned_users  = optional(list(string), [])<br/>  }))</pre> | n/a | yes |
| <a name="input_application_name"></a> [application\_name](#input\_application\_name) | The name of the application | `string` | n/a | yes |
| <a name="input_redirect_urls"></a> [redirect\_urls](#input\_redirect\_urls) | A list of redirect URIs for the application | `list(string)` | n/a | yes |
| <a name="input_access_token_issuance_enabled"></a> [access\_token\_issuance\_enabled](#input\_access\_token\_issuance\_enabled) | Whether access token issuance is enabled | `bool` | `false` | no |
| <a name="input_certificate_encoding"></a> [certificate\_encoding](#input\_certificate\_encoding) | Specifies the encoding used for the supplied certificate data. Must be one of `pem`, `base64` or `hex` | `string` | `"pem"` | no |
| <a name="input_certificate_path"></a> [certificate\_path](#input\_certificate\_path) | The path to the certificate file for this service principal | `string` | `""` | no |
| <a name="input_certificate_type"></a> [certificate\_type](#input\_certificate\_type) | The type of key/certificate. Must be one of AsymmetricX509Cert or Symmetric | `string` | `"AsymmetricX509Cert"` | no |
| <a name="input_description"></a> [description](#input\_description) | A description of the service principal provided for internal end-users | `string` | `null` | no |
| <a name="input_do_grant_permissions_on_create"></a> [do\_grant\_permissions\_on\_create](#input\_do\_grant\_permissions\_on\_create) | Used to conditionally create MS Graph permissions which needs GA permissions or Directory.ReadWrite.All when using service principal | `bool` | `false` | no |
| <a name="input_enable_service_principal_certificate"></a> [enable\_service\_principal\_certificate](#input\_enable\_service\_principal\_certificate) | Whether to manage a certificate associated with the service principal within Azure Active Directory | `bool` | `false` | no |
| <a name="input_id_token_issuance_enabled"></a> [id\_token\_issuance\_enabled](#input\_id\_token\_issuance\_enabled) | Whether ID token issuance is enabled | `bool` | `false` | no |
| <a name="input_identifier_uris"></a> [identifier\_uris](#input\_identifier\_uris) | A list of URIs that identify the application within your directory | `list(string)` | `[]` | no |
| <a name="input_is_groups_claims_in_id_token"></a> [is\_groups\_claims\_in\_id\_token](#input\_is\_groups\_claims\_in\_id\_token) | Backward-compat: when true, adds 'groups' claim to id\_token (kept for compatibility). If using optional\_id\_token\_claims, consider setting false and adding 'groups' to the list | `bool` | `false` | no |
| <a name="input_key_id"></a> [key\_id](#input\_key\_id) | A UUID used to uniquely identify this certificate. If not specified a UUID will be automatically generated | `string` | `null` | no |
| <a name="input_msgraph_application_permissions"></a> [msgraph\_application\_permissions](#input\_msgraph\_application\_permissions) | A list of Microsoft Graph application permissions to assign to the application | `list(string)` | `[]` | no |
| <a name="input_msgraph_delegated_permissions"></a> [msgraph\_delegated\_permissions](#input\_msgraph\_delegated\_permissions) | A list of Microsoft Graph delegated permissions to assign to the application | `list(string)` | `[]` | no |
| <a name="input_optional_id_token_claims"></a> [optional\_id\_token\_claims](#input\_optional\_id\_token\_claims) | List of additional claims to include in id\_token. Each object can contain: name (string), essential (bool, optional), additional\_properties (list(string), optional), source (string, optional) | <pre>list(object({<br/>    name                  = string<br/>    essential             = optional(bool, false)<br/>    additional_properties = optional(list(string), [])<br/>    source                = optional(string, null)<br/>  }))</pre> | `[]` | no |
| <a name="input_password_end_date"></a> [password\_end\_date](#input\_password\_end\_date) | The relative duration or RFC3339 rotation timestamp after which the password expires | `string` | `null` | no |
| <a name="input_password_rotation_in_days"></a> [password\_rotation\_in\_days](#input\_password\_rotation\_in\_days) | Number of days to add to the base timestamp to configure the rotation timestamp. When the current time has passed the rotation timestamp, the resource will trigger recreation. Conflicts with `password_end_date`, `password_rotation_in_years` and either one must be specified, not all | `number` | `null` | no |
| <a name="input_password_rotation_in_years"></a> [password\_rotation\_in\_years](#input\_password\_rotation\_in\_years) | Number of years to add to the base timestamp to configure the password rotation timestamp. Conflicts with password\_end\_date and either one is specified and not both | `number` | `2` | no |
| <a name="input_sign_in_audience"></a> [sign\_in\_audience](#input\_sign\_in\_audience) | The Microsoft account types that are supported for the current application. Must be one of `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount` | `string` | `"AzureADMyOrg"` | no |
| <a name="input_single_page_application"></a> [single\_page\_application](#input\_single\_page\_application) | Whether the application is a single page application (SPA) | `bool` | `false` | no |
| <a name="input_web_homepage_url"></a> [web\_homepage\_url](#input\_web\_homepage\_url) | Landing page URL for the application. This is the URL where users are redirected after signing in | `string` | `null` | no |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_client_id"></a> [client\_id](#output\_client\_id) | The application id of AzureAD application created. |
| <a name="output_client_secret"></a> [client\_secret](#output\_client\_secret) | Password for service principal. |
| <a name="output_service_principal_application_id"></a> [service\_principal\_application\_id](#output\_service\_principal\_application\_id) | The object id of service principal. Can be used to assign roles to user. |
| <a name="output_service_principal_id"></a> [service\_principal\_id](#output\_service\_principal\_id) | The object id of service principal. Can be used to assign roles to user. |
| <a name="output_service_principal_name"></a> [service\_principal\_name](#output\_service\_principal\_name) | The object id of service principal. Can be used to assign roles to user. |
| <a name="output_service_principal_object_id"></a> [service\_principal\_object\_id](#output\_service\_principal\_object\_id) | The object id of service principal. Can be used to assign roles to user. |
| <a name="output_tenant_id"></a> [tenant\_id](#output\_tenant\_id) | The tenant id of AzureAD application created. |
## Resources

| Name | Type |
|------|------|
| [azuread_app_role_assignment.group_assignments](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/app_role_assignment) | resource |
| [azuread_app_role_assignment.msgraph](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/app_role_assignment) | resource |
| [azuread_app_role_assignment.user_assignments](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/app_role_assignment) | resource |
| [azuread_application.main](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/application) | resource |
| [azuread_application_certificate.main](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/application_certificate) | resource |
| [azuread_application_password.main](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/application_password) | resource |
| [azuread_service_principal.main](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/service_principal) | resource |
| [azuread_service_principal_delegated_permission_grant.msgraph](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/service_principal_delegated_permission_grant) | resource |
| [time_rotating.main](https://registry.terraform.io/providers/hashicorp/time/latest/docs/resources/rotating) | resource |
| [azuread_application_published_app_ids.well_known](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/application_published_app_ids) | data source |
| [azuread_client_config.current](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/client_config) | data source |
| [azuread_group.by_display_name](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/group) | data source |
| [azuread_service_principal.msgraph](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/service_principal) | data source |
| [azuread_user.by_user_principal_name](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/user) | data source |
| [azuread_user.owners_by_principal_name](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/user) | data source |

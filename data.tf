//GET Current Client Config for Ownership
data "azuread_client_config" "current" {}

//GET ID GROUP FROM DISPLAY NAME
data "azuread_group" "by_display_name" {
  for_each = toset(flatten([
    for role in var.app_roles : lookup(role, "assigned_groups", [])
  ]))
  display_name = each.value
}
// GET USER OBJECT BY USER PRINCIPAL NAME
data "azuread_user" "by_user_principal_name" {
  for_each = toset(flatten([
    for role in var.app_roles : lookup(role, "assigned_users", [])
  ]))
  user_principal_name = each.value
}

data "azuread_user" "owners_by_principal_name" {
  for_each            = toset(var.app_owners)
  user_principal_name = each.key
}

//Get well-known published app ids
data "azuread_application_published_app_ids" "well_known" {}

data "azuread_service_principal" "msgraph" {
  client_id = data.azuread_application_published_app_ids.well_known.result.MicrosoftGraph
}
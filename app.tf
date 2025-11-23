resource "azuread_application" "main" {
  display_name            = var.application_name
  owners                  = local.owners_object_ids
  sign_in_audience        = var.sign_in_audience
  group_membership_claims = var.is_groups_claims_in_id_token ? ["ApplicationGroup"] : null
  identifier_uris         = var.identifier_uris

  dynamic "web" {
    for_each = var.single_page_application ? [] : [1]
    content {
      homepage_url  = var.web_homepage_url
      redirect_uris = var.redirect_urls

      implicit_grant {
        access_token_issuance_enabled = var.access_token_issuance_enabled
        id_token_issuance_enabled     = var.id_token_issuance_enabled
      }
    }
  }

  dynamic "optional_claims" {
    for_each = (
      length(var.optional_id_token_claims) > 0 || var.is_groups_claims_in_id_token
    ) ? [1] : []

    content {
      # backward-compat with is_groups_claims_in_id_token
      dynamic "id_token" {
        for_each = concat(
          var.is_groups_claims_in_id_token ? [
            {
              name                  = "groups"
              essential             = false
              additional_properties = ["sam_account_name"]
              source                = null
            }
          ] : [],
          var.optional_id_token_claims
        )
        content {
          name = id_token.value.name

          # Protection against unset values in vars
          additional_properties = length(id_token.value.additional_properties) > 0 ? id_token.value.additional_properties : null
          essential             = lookup(id_token.value, "essential", false)
          source                = lookup(id_token.value, "source", null)
        }
      }
    }
  }

  dynamic "single_page_application" {
    for_each = var.single_page_application ? [1] : []
    content {
      redirect_uris = var.redirect_urls
    }
  }

  dynamic "app_role" {
    for_each = var.app_roles
    content {
      allowed_member_types = ["User"]
      description          = app_role.value.description
      display_name         = app_role.value.name
      enabled              = true
      id                   = uuidv5("6ba7b810-9dad-11d1-80b4-00c04fd430c8", app_role.value.name)
      value                = app_role.value.name
    }
  }

  required_resource_access {
    resource_app_id = data.azuread_application_published_app_ids.well_known.result.MicrosoftGraph

    resource_access {
      id   = data.azuread_service_principal.msgraph.oauth2_permission_scope_ids["User.Read"]
      type = "Scope"
    }

    # Delegated (scopes)
    dynamic "resource_access" {
      for_each = [for p in var.msgraph_delegated_permissions : p if p != "User.Read"] #backward-compat exclusion
      content {
        id   = data.azuread_service_principal.msgraph.oauth2_permission_scope_ids[resource_access.value]
        type = "Scope"
      }
    }

    # Application (scopes)
    dynamic "resource_access" {
      for_each = var.msgraph_application_permissions
      content {
        id   = data.azuread_service_principal.msgraph.app_role_ids[resource_access.value]
        type = "Role"
      }
    }
  }

  feature_tags {
    enterprise = true
    hide       = false
  }
}

# Grant for delegated permissions (Scopes)
resource "azuread_service_principal_delegated_permission_grant" "msgraph" {
  count = var.do_grant_permissions_on_create && length(var.msgraph_delegated_permissions) > 0 ? 1 : 0
  
  service_principal_object_id          = azuread_service_principal.main.object_id
  resource_service_principal_object_id = data.azuread_service_principal.msgraph.object_id
  claim_values                         = var.msgraph_delegated_permissions
}

# Grant for application permissions (App Roles)
resource "azuread_app_role_assignment" "msgraph" {
  for_each = var.do_grant_permissions_on_create ? toset(var.msgraph_application_permissions) : []
  
  app_role_id         = data.azuread_service_principal.msgraph.app_role_ids[each.value]
  principal_object_id = azuread_service_principal.main.object_id
  resource_object_id  = data.azuread_service_principal.msgraph.object_id
}

resource "azuread_service_principal" "main" {
  client_id                    = azuread_application.main.client_id
  owners                       = local.owners_object_ids
  description                  = var.description
  app_role_assignment_required = true
}

# Role assignments based on group CN
resource "azuread_app_role_assignment" "group_assignments" {
  for_each = {
    for group in local.group_assignments :
    "${group.app_role_value}_${group.group_id}" => group
  }

  app_role_id         = local.app_role_map[each.value.app_role_value]
  principal_object_id = each.value.group_id
  resource_object_id  = azuread_service_principal.main.object_id
}

# User assignements based on user email
resource "azuread_app_role_assignment" "user_assignments" {
  for_each = {
    for user in local.user_assignments :
    "${user.app_role_value}_${user.user_email}" => user
  }

  app_role_id         = local.app_role_map[each.value.app_role_value]
  principal_object_id = data.azuread_user.by_user_principal_name[each.value.user_email].object_id
  resource_object_id  = azuread_service_principal.main.object_id
}

resource "time_rotating" "main" {
  rotation_rfc3339 = var.password_end_date
  rotation_years   = var.password_rotation_in_years
  rotation_days    = var.password_rotation_in_days

  triggers = {
    end_date = var.password_end_date
    years    = var.password_rotation_in_years
    days     = var.password_rotation_in_days
  }
}

resource "azuread_application_password" "main" {
  count          = var.enable_service_principal_certificate == false ? 1 : 0
  application_id = azuread_application.main.id
  rotate_when_changed = {
    rotation = time_rotating.main.id
  }
}

resource "azuread_application_certificate" "main" {
  count          = var.enable_service_principal_certificate == true ? 1 : 0
  application_id = azuread_application.main.id
  type           = var.certificate_type
  encoding       = var.certificate_encoding
  key_id         = var.key_id
  value          = file(var.certificate_path)
  end_date       = time_rotating.main.id
}
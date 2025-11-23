// Locals needed for app role assignment
locals {
  app_role_map = {
    for role in azuread_application.main.app_role :
    role.value => role.id
  }

  group_assignments = flatten([
    for role in var.app_roles : [
      for group_name in lookup(role, "assigned_groups", []) : {
        app_role_value = role.name
        group_id       = data.azuread_group.by_display_name[group_name].object_id
      }
    ]
  ])

  user_assignments = flatten([
    for role in var.app_roles : [
      for user in lookup(role, "assigned_users", []) : {
        user_email     = user
        app_role_value = role.name
      }
    ]
  ])

  owners_object_ids = [for owner in var.app_owners : data.azuread_user.owners_by_principal_name[owner].object_id]
}

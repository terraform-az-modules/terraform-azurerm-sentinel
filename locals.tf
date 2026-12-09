##-----------------------------------------------------------------------------
## Locals
##-----------------------------------------------------------------------------
locals {
  name                               = var.custom_name != null ? var.custom_name : module.labels.id
  role_definition_resource_substring = "/providers/Microsoft.Authorization/roleDefinitions"
}

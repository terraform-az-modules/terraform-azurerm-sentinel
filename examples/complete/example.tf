provider "azurerm" {
  features {}
}

data "azurerm_client_config" "current" {}

module "resource_group" {
  source      = "terraform-az-modules/resource-group/azurerm"
  version     = "1.0.4"
  name        = "core"
  environment = "dev"
  location    = "centralus"
  label_order = ["name", "environment", "location"]
}

# ------------------------------------------------------------------------------
# Log Analytics
# ------------------------------------------------------------------------------
module "log-analytics" {
  source                      = "terraform-az-modules/log-analytics/azurerm"
  version                     = "2.1.1"
  name                        = "core"
  environment                 = "dev"
  label_order                 = ["name", "environment", "location"]
  log_analytics_workspace_sku = "PerGB2018"
  resource_group_name         = module.resource_group.resource_group_name
  location                    = module.resource_group.resource_group_location
}

module "sentinel" {
  depends_on                 = [module.log-analytics]
  source                     = "../../"
  name                       = "core"
  environment                = "dev"
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  subscription_id            = data.azurerm_client_config.current.subscription_id
  log_analytics_workspace_id = module.log-analytics.workspace_id

  # Alert rules
  enable_scheduled_rule = true
  enable_fusion_rule    = true
  fusion_enabled        = true

  # Automation rule: add a triage task to every new incident
  enable_automation_rule  = true
  automation_enabled      = true
  automation_display_name = "Triage new incidents"
  automation_action_tasks = [
    {
      order       = 1
      title       = "Triage"
      description = "Review the incident and assign an owner."
    }
  ]
  automation_action_incidents = [
    {
      order    = 2
      status   = "Active"
      severity = "Medium"
      labels   = ["triage"]
    }
  ]

  # Read access to Sentinel data for the identity running Terraform
  role_assignments = {
    sentinel_reader = {
      role_definition_id_or_name = "Microsoft Sentinel Reader"
      principal_id               = data.azurerm_client_config.current.object_id
    }
  }
}

provider "azurerm" {
  features {}
}

##-----------------------------------------------------------------------------
## Sentinel on an existing Log Analytics workspace (placeholder IDs)
##-----------------------------------------------------------------------------
module "sentinel" {
  source                     = "../../"
  name                       = "core"
  environment                = "dev"
  tenant_id                  = "00000000-0000-0000-0000-000000000000"
  subscription_id            = "00000000-0000-0000-0000-000000000000"
  log_analytics_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-core-dev/providers/Microsoft.OperationalInsights/workspaces/log-core-dev"
}

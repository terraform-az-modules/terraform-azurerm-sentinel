mock_provider "azurerm" {
  mock_resource "azurerm_sentinel_log_analytics_workspace_onboarding" {
    defaults = {
      id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-core-dev/providers/Microsoft.OperationalInsights/workspaces/log-core-dev/providers/Microsoft.SecurityInsights/onboardingStates/default"
      workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-core-dev/providers/Microsoft.OperationalInsights/workspaces/log-core-dev"
    }
  }
}

mock_provider "random" {
  mock_resource "random_uuid" {
    defaults = {
      result = "11111111-2222-3333-4444-555555555555"
    }
  }
}

variables {
  name                       = "core"
  environment                = "test"
  tenant_id                  = "00000000-0000-0000-0000-000000000000"
  subscription_id            = "00000000-0000-0000-0000-000000000000"
  log_analytics_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-core-dev/providers/Microsoft.OperationalInsights/workspaces/log-core-dev"
}

# Every optional input at its default: onboarding plus the default scheduled rule.
run "defaults" {
  command = apply

  assert {
    condition     = length(azurerm_sentinel_log_analytics_workspace_onboarding.main) == 1
    error_message = "Workspace onboarding should be created when the module is enabled."
  }

  assert {
    condition     = azurerm_sentinel_log_analytics_workspace_onboarding.main[0].workspace_id == var.log_analytics_workspace_id
    error_message = "Onboarding should use the given Log Analytics workspace."
  }

  assert {
    condition     = length(azurerm_sentinel_alert_rule_scheduled.main) == 1
    error_message = "The scheduled rule is on by default."
  }

  assert {
    condition     = azurerm_sentinel_alert_rule_scheduled.main[0].name == "scheduled-core-test-cus"
    error_message = "Scheduled rule name should follow the naming convention with the prefix first."
  }

  assert {
    condition     = length(azurerm_sentinel_alert_rule_fusion.main) == 0 && length(azurerm_sentinel_automation_rule.main) == 0
    error_message = "Fusion and automation rules are off by default."
  }

  assert {
    condition     = output.sentinel_workspace_id == var.log_analytics_workspace_id
    error_message = "sentinel_workspace_id output should be the onboarded workspace."
  }
}

# Code behind the azurerm floor (4.43.0): fusion rule without `name` and the
# automation rule `action_incident_task` block.
run "fusion_and_automation_rule" {
  command = apply

  variables {
    enable_fusion_rule     = true
    fusion_enabled         = true
    enable_automation_rule = true
    automation_enabled     = true
    automation_action_tasks = [
      {
        order       = 1
        title       = "Triage"
        description = "Review the incident."
      }
    ]
    automation_action_incidents = [
      {
        order                  = 2
        status                 = "Active"
        severity               = "Medium"
        owner_id               = null
        labels                 = ["triage"]
        classification         = null
        classification_comment = null
      }
    ]
  }

  assert {
    condition     = length(azurerm_sentinel_alert_rule_fusion.main) == 1
    error_message = "Fusion rule should be created when enabled."
  }

  assert {
    condition     = azurerm_sentinel_alert_rule_fusion.main[0].log_analytics_workspace_id == var.log_analytics_workspace_id
    error_message = "Fusion rule should target the onboarded workspace."
  }

  assert {
    condition     = length(azurerm_sentinel_automation_rule.main[0].action_incident_task) == 1 && length(azurerm_sentinel_automation_rule.main[0].action_incident) == 1
    error_message = "Automation rule should carry the incident task and the incident action."
  }

  assert {
    condition     = azurerm_sentinel_automation_rule.main[0].name == "11111111-2222-3333-4444-555555555555"
    error_message = "Automation rule name should fall back to the generated UUID."
  }

  assert {
    condition     = output.sentinel_automation_rule_id != null && output.sentinel_alert_rule_fusion_id != null
    error_message = "Rule ID outputs should be set when the rules exist."
  }
}

# Suffix naming instead of prefix.
run "suffix_naming" {
  command = plan

  variables {
    resource_position_prefix = false
  }

  assert {
    condition     = azurerm_sentinel_alert_rule_scheduled.main[0].name == "core-test-cus-scheduled"
    error_message = "With resource_position_prefix = false the type keyword goes last."
  }
}

# Module disabled: nothing is created and every output is null.
run "disabled" {
  command = plan

  variables {
    enable                 = false
    enable_fusion_rule     = true
    enable_automation_rule = true
    enable_aad_connector   = true
  }

  assert {
    condition     = length(azurerm_sentinel_log_analytics_workspace_onboarding.main) == 0
    error_message = "No onboarding when enable = false."
  }

  assert {
    condition = (
      length(azurerm_sentinel_alert_rule_scheduled.main) == 0 &&
      length(azurerm_sentinel_alert_rule_fusion.main) == 0 &&
      length(azurerm_sentinel_automation_rule.main) == 0 &&
      length(azurerm_sentinel_data_connector_azure_active_directory.main) == 0 &&
      length(random_uuid.automation_rule) == 0
    )
    error_message = "No resources when enable = false, even with features switched on."
  }

  assert {
    condition     = output.sentinel_workspace_id == null && output.sentinel_alert_rule_scheduled_id == null
    error_message = "Outputs should be null when the module is disabled."
  }
}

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

  assert {
    condition     = output.resource_id == azurerm_sentinel_log_analytics_workspace_onboarding.main[0].id && output.name == "log-core-dev"
    error_message = "resource_id should be the onboarding ID and name the workspace name."
  }

  assert {
    condition     = output.resource.workspace_id == var.log_analytics_workspace_id
    error_message = "resource output should be the onboarding resource."
  }

  assert {
    condition     = length(azurerm_role_assignment.main) == 0 && length(output.role_assignment_ids) == 0
    error_message = "No role assignments by default."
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
        order    = 2
        status   = "Active"
        severity = "Medium"
        labels   = ["triage"]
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
    role_assignments = {
      reader = {
        role_definition_id_or_name = "Microsoft Sentinel Reader"
        principal_id               = "aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee"
      }
    }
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
      length(random_uuid.automation_rule) == 0 &&
      length(azurerm_role_assignment.main) == 0
    )
    error_message = "No resources when enable = false, even with features switched on."
  }

  assert {
    condition     = output.sentinel_workspace_id == null && output.sentinel_alert_rule_scheduled_id == null && output.resource_id == null && output.name == null
    error_message = "Outputs should be null when the module is disabled."
  }
}

# Role assignments on the workspace: by role name and by role definition ID.
run "role_assignments" {
  command = plan

  variables {
    role_assignments = {
      reader = {
        role_definition_id_or_name = "Microsoft Sentinel Reader"
        principal_id               = "aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee"
        principal_type             = "Group"
      }
      responder = {
        role_definition_id_or_name = "/subscriptions/00000000-0000-0000-0000-000000000000/providers/Microsoft.Authorization/roleDefinitions/3e150937-b8fe-4cfb-8069-0eaf05ecd056"
        principal_id               = "bbbbbbbb-cccc-dddd-eeee-ffffffffffff"
      }
    }
  }

  assert {
    condition     = length(azurerm_role_assignment.main) == 2
    error_message = "One role assignment per map entry."
  }

  assert {
    condition     = azurerm_role_assignment.main["reader"].scope == var.log_analytics_workspace_id && azurerm_role_assignment.main["reader"].role_definition_name == "Microsoft Sentinel Reader"
    error_message = "A role name should go to role_definition_name, scoped to the workspace."
  }

  assert {
    condition     = azurerm_role_assignment.main["responder"].role_definition_id == "/subscriptions/00000000-0000-0000-0000-000000000000/providers/Microsoft.Authorization/roleDefinitions/3e150937-b8fe-4cfb-8069-0eaf05ecd056"
    error_message = "A role definition ID should go to role_definition_id."
  }
}

# Incident action with only `order` and `severity`: the other attributes are optional.
run "incident_action_optional_attributes" {
  command = plan

  variables {
    enable_automation_rule = true
    automation_action_incidents = [
      {
        order    = 1
        severity = "High"
      }
    ]
  }

  assert {
    condition     = azurerm_sentinel_automation_rule.main[0].action_incident[0].severity == "High" && azurerm_sentinel_automation_rule.main[0].action_incident[0].owner_id == null
    error_message = "Incident action should accept only order and severity."
  }
}

# Azure rejects an automation rule with only task actions: the module stops it at plan.
run "tasks_without_other_actions_rejected" {
  command = plan

  variables {
    enable_automation_rule = true
    automation_action_tasks = [
      {
        order = 1
        title = "Triage"
      }
    ]
  }

  expect_failures = [var.automation_action_tasks]
}

# Enum and GUID validations.
run "invalid_severity_rejected" {
  command = plan

  variables {
    scheduled_severity = "Critical"
  }

  expect_failures = [var.scheduled_severity]
}

run "invalid_fusion_severity_rejected" {
  command = plan

  variables {
    enable_fusion_rule = true
    fusion_sources = [
      {
        name = "Anomalies"
        sub_types = [
          {
            name               = "x"
            severities_allowed = ["Critical"]
          }
        ]
      }
    ]
  }

  expect_failures = [var.fusion_sources]
}

run "invalid_tenant_id_rejected" {
  command = plan

  variables {
    tenant_id = "not-a-guid"
  }

  expect_failures = [var.tenant_id]
}

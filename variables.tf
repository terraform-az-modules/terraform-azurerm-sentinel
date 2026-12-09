##-----------------------------------------------------------------------------
## Naming convention
##-----------------------------------------------------------------------------
variable "custom_name" {
  type        = string
  default     = null
  description = "Override default naming convention"
}

variable "resource_position_prefix" {
  type        = bool
  default     = true
  description = <<EOT
Controls the placement of the resource type keyword (e.g., "vnet", "ddospp") in the resource name.

- If true, the keyword is prepended: "vnet-core-dev".
- If false, the keyword is appended: "core-dev-vnet".

This helps maintain naming consistency based on organizational preferences.
EOT
}

##-----------------------------------------------------------------------------
## Labels
##-----------------------------------------------------------------------------
variable "name" {
  type        = string
  default     = "core"
  description = "Name (e.g. `app` or `cluster`)."
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment (e.g. `prod`, `dev`, `staging`)."
}

variable "managedby" {
  type        = string
  default     = "terraform-az-modules"
  description = "ManagedBy, eg 'terraform-az-modules'."
}

variable "extra_tags" {
  type        = map(string)
  default     = {}
  nullable    = false
  description = "Extra tags to apply to resources."
}

variable "repository" {
  type        = string
  default     = "https://github.com/terraform-az-modules/terraform-azurerm-sentinel"
  description = "Terraform current module repo"

  validation {
    condition     = can(regex("^https://", var.repository))
    error_message = "The module-repo value must be a valid Git repo link."
  }
}

variable "location" {
  type        = string
  default     = "centralus"
  description = "Azure region for resources."
}

variable "deployment_mode" {
  type        = string
  default     = "terraform"
  description = "Specifies how the infrastructure/resource is deployed."
}

variable "label_order" {
  type        = list(any)
  default     = ["name", "environment", "location"]
  description = "Order of labels used to construct resource names or tags."
}

##-----------------------------------------------------------------------------
## Global Variables
##-----------------------------------------------------------------------------
variable "enable" {
  type        = bool
  default     = true
  description = "Set to false to prevent the module from creating any resources."
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "The resource ID of the Log Analytics Workspace where Sentinel is deployed."

  validation {
    condition     = can(regex("(?i)^/subscriptions/[^/]+/resourceGroups/[^/]+/providers/Microsoft\\.OperationalInsights/workspaces/[^/]+$", var.log_analytics_workspace_id))
    error_message = "log_analytics_workspace_id must be a Log Analytics workspace resource ID (/subscriptions/.../providers/Microsoft.OperationalInsights/workspaces/<name>)."
  }
}

variable "tenant_id" {
  type        = string
  description = "The Azure AD tenant ID."

  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.tenant_id))
    error_message = "tenant_id must be a GUID."
  }
}

variable "subscription_id" {
  type        = string
  description = "The Azure subscription ID."

  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.subscription_id))
    error_message = "subscription_id must be a GUID."
  }
}

##-----------------------------------------------------------------------------
# Data Connector Enable/Disable Flags (non-nonsense defaults)
##-----------------------------------------------------------------------------
variable "enable_aad_connector" {
  type        = bool
  default     = false
  description = "Enable Azure Active Directory data connector (often locked by Defender portal primary workspace)."
}

variable "enable_aatp_connector" {
  type        = bool
  default     = false
  description = "Enable Azure Advanced Threat Protection / Defender for Identity data connector."
}

variable "enable_asc_connector" {
  type        = bool
  default     = true
  description = "Enable Azure Security Center / Defender for Cloud data connector."
}

variable "enable_dynamics_connector" {
  type        = bool
  default     = false
  description = "Enable Dynamics 365 data connector."
}

variable "enable_iot_connector" {
  type        = bool
  default     = false
  description = "Enable IoT data connector."
}

variable "enable_mcas_connector" {
  type        = bool
  default     = false
  description = "Enable Microsoft Cloud App Security / Defender for Cloud Apps data connector."
}

variable "enable_mdatp_connector" {
  type        = bool
  default     = false
  description = "Enable Microsoft Defender for Endpoint (MDATP) data connector."
}

variable "enable_mti_connector" {
  type        = bool
  default     = true
  description = "Enable Microsoft Threat Intelligence data connector."
}

variable "enable_mtp_connector" {
  type        = bool
  default     = false
  description = "Enable Microsoft Threat Protection / Defender XDR data connector."
}

variable "enable_office365_connector" {
  type        = bool
  default     = false
  description = "Enable Office 365 data connector."
}

variable "enable_office365_project_connector" {
  type        = bool
  default     = false
  description = "Enable Office 365 Project data connector."
}

variable "enable_office_atp_connector" {
  type        = bool
  default     = false
  description = "Enable Office ATP data connector."
}

variable "enable_office_irm_connector" {
  type        = bool
  default     = false
  description = "Enable Office IRM data connector."
}

variable "enable_office_powerbi_connector" {
  type        = bool
  default     = false
  description = "Enable Office Power BI data connector."
}

variable "enable_ti_connector" {
  type        = bool
  default     = false
  description = "Enable Threat Intelligence data connector (often requires tenant admin roles)."
}

variable "enable_ti_taxii_connector" {
  type        = bool
  default     = false
  description = "Enable Threat Intelligence TAXII data connector."
}

##-----------------------------------------------------------------------------
# Microsoft Cloud App Security Specific Variables
##-----------------------------------------------------------------------------
variable "mcas_alerts_enabled" {
  type        = bool
  default     = false
  description = "Enable alerts for Microsoft Cloud App Security connector (relevant only if enable_mcas_connector=true)."
}

variable "mcas_discovery_logs_enabled" {
  type        = bool
  default     = false
  description = "Enable discovery logs for Microsoft Cloud App Security connector (relevant only if enable_mcas_connector=true)."
}

##-----------------------------------------------------------------------------
# Office 365 Specific Variables
##-----------------------------------------------------------------------------
variable "office365_exchange_enabled" {
  type        = bool
  default     = false
  description = "Enable Exchange logs for Office 365 connector."
}

variable "office365_teams_enabled" {
  type        = bool
  default     = false
  description = "Enable Teams logs for Office 365 connector."
}

variable "office365_sharepoint_enabled" {
  type        = bool
  default     = false
  description = "Enable SharePoint logs for Office 365 connector."
}

##-----------------------------------------------------------------------------
# Microsoft Threat Intelligence Variables
##-----------------------------------------------------------------------------
variable "mti_lookback_date" {
  type        = string
  default     = "1970-01-01T00:00:00Z"
  description = "Lookback date for Microsoft Threat Intelligence connector (ISO 8601)."
}

##-----------------------------------------------------------------------------
# Threat Intelligence Variables
##-----------------------------------------------------------------------------
variable "ti_lookback_date" {
  type        = string
  default     = "1970-01-01T00:00:00Z"
  description = "Lookback date for Threat Intelligence connector (ISO 8601)."
}

##-----------------------------------------------------------------------------
# Threat Intelligence TAXII Variables
##-----------------------------------------------------------------------------
variable "ti_taxii_display_name" {
  type        = string
  default     = null
  description = "Display name for TAXII connector."
}

variable "ti_taxii_api_root_url" {
  type        = string
  default     = ""
  description = "API root URL for TAXII server."
}

variable "ti_taxii_collection_id" {
  type        = string
  default     = ""
  description = "Collection ID for TAXII feed."
}

variable "ti_taxii_user_name" {
  type        = string
  default     = ""
  sensitive   = true
  description = "Username for TAXII authentication."
}

variable "ti_taxii_password" {
  type        = string
  default     = ""
  sensitive   = true
  description = "Password for TAXII authentication."
}

variable "ti_taxii_polling_frequency" {
  type        = string
  default     = "OnceAnHour"
  description = "Polling frequency for TAXII connector (OnceAMinute, OnceAnHour, OnceADay)."

  validation {
    condition     = contains(["OnceAMinute", "OnceAnHour", "OnceADay"], var.ti_taxii_polling_frequency)
    error_message = "Polling frequency must be OnceAMinute, OnceAnHour, or OnceADay."
  }
}

variable "ti_taxii_lookback_date" {
  type        = string
  default     = "1970-01-01T00:00:00Z"
  description = "Lookback date for TAXII connector (ISO 8601)."
}

##-----------------------------------------------------------------------------
# Fusion Alert Rule Variables (kept OFF)
##-----------------------------------------------------------------------------
variable "enable_fusion_rule" {
  type        = bool
  default     = false
  description = "Enable Fusion alert rule."
}

variable "fusion_alert_rule_template_guid" {
  type        = string
  default     = "f71aba3d-28fb-450b-b192-4e76a83015c8"
  description = "Fusion alert rule template GUID."

  validation {
    condition     = var.fusion_alert_rule_template_guid == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.fusion_alert_rule_template_guid))
    error_message = "fusion_alert_rule_template_guid must be a GUID or null."
  }
}

variable "fusion_enabled" {
  type        = bool
  default     = false
  description = "Enable fusion rule execution."
}

variable "fusion_sources" {
  type = list(object({
    name    = string
    enabled = optional(bool, true)
    sub_types = optional(list(object({
      name               = string
      enabled            = optional(bool, true)
      severities_allowed = list(string)
    })), [])
  }))
  default     = []
  nullable    = false
  description = <<EOT
Fusion rule sources configuration. Each entry:
- `name`: source name, for example `Anomalies` or `Alert providers`.
- `enabled`: whether the source is used. Default `true`.
- `sub_types`: list of sub types, each with `name`, `enabled` (default `true`) and
  `severities_allowed` (any of High, Medium, Low, Informational). Default `[]`.
EOT

  validation {
    condition = alltrue(flatten([
      for src in var.fusion_sources : [
        for st in src.sub_types : [
          for sev in st.severities_allowed : contains(["High", "Medium", "Low", "Informational"], sev)
        ]
      ]
    ]))
    error_message = "fusion_sources[*].sub_types[*].severities_allowed may only contain High, Medium, Low or Informational."
  }
}

##-----------------------------------------------------------------------------
# ML Behavior Analytics Variables (kept OFF)
##-----------------------------------------------------------------------------
variable "enable_ml_behavior_analytics_rule" {
  type        = bool
  default     = false
  description = "Enable ML Behavior Analytics rule."
}

variable "ml_behavior_analytics_template_guid" {
  type        = string
  default     = "737a2ce1-70a3-4968-9e90-3e6aca836abf"
  description = "ML Behavior Analytics template GUID."

  validation {
    condition     = var.ml_behavior_analytics_template_guid == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.ml_behavior_analytics_template_guid))
    error_message = "ml_behavior_analytics_template_guid must be a GUID or null."
  }
}

variable "ml_behavior_analytics_enabled" {
  type        = bool
  default     = false
  description = "Enable ML Behavior Analytics execution."
}

##-----------------------------------------------------------------------------
# MS Security Incident Variables (kept OFF)
##-----------------------------------------------------------------------------
variable "enable_ms_security_incident_rule" {
  type        = bool
  default     = false
  description = "Enable MS Security Incident rule."
}

variable "ms_security_display_name" {
  type        = string
  default     = "MS Security Incident Alert Rule"
  description = "Display name for MS Security Incident rule."
}

variable "ms_security_product_filter" {
  type        = string
  default     = "Microsoft Cloud App Security"
  description = "Product filter for MS Security Incident."
}

variable "ms_security_severity_filter" {
  type        = list(string)
  default     = ["High", "Medium"]
  description = "Severity filter for MS Security Incident."

  validation {
    condition     = var.ms_security_severity_filter == null ? true : length(var.ms_security_severity_filter) > 0 && alltrue([for s in var.ms_security_severity_filter : contains(["High", "Medium", "Low", "Informational"], s)])
    error_message = "ms_security_severity_filter needs at least one of High, Medium, Low, Informational."
  }
}

variable "ms_security_template_guid" {
  type        = string
  default     = null
  description = "MS Security template GUID."

  validation {
    condition     = var.ms_security_template_guid == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.ms_security_template_guid))
    error_message = "ms_security_template_guid must be a GUID or null."
  }
}

variable "ms_security_description" {
  type        = string
  default     = null
  description = "Description for MS Security Incident rule."
}

variable "ms_security_enabled" {
  type        = bool
  default     = false
  description = "Enable MS Security Incident execution."
}

variable "ms_security_display_name_filter" {
  type        = list(string)
  default     = []
  nullable    = false
  description = "Display name filter."
}

variable "ms_security_display_name_exclude_filter" {
  type        = list(string)
  default     = []
  nullable    = false
  description = "Display name exclude filter."
}

##-----------------------------------------------------------------------------
# NRT Alert Rule Variables (kept OFF)
##-----------------------------------------------------------------------------
variable "enable_nrt_rule" {
  type        = bool
  default     = false
  description = "Enable NRT alert rule."
}

variable "nrt_display_name" {
  type        = string
  default     = "NRT Alert Rule"
  description = "Display name for NRT rule."
}

variable "nrt_severity" {
  type        = string
  default     = "High"
  description = "Severity for NRT rule."

  validation {
    condition     = var.nrt_severity == null ? true : contains(["High", "Medium", "Low", "Informational"], var.nrt_severity)
    error_message = "nrt_severity must be High, Medium, Low or Informational."
  }
}

variable "nrt_query" {
  type        = string
  default     = ""
  description = "KQL query for NRT rule."
}

variable "nrt_template_guid" {
  type        = string
  default     = null
  description = "NRT template GUID."

  validation {
    condition     = var.nrt_template_guid == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.nrt_template_guid))
    error_message = "nrt_template_guid must be a GUID or null."
  }
}

variable "nrt_template_version" {
  type        = string
  default     = null
  description = "NRT template version."
}

variable "nrt_description" {
  type        = string
  default     = null
  description = "Description for NRT rule."
}

variable "nrt_enabled" {
  type        = bool
  default     = false
  description = "Enable NRT rule execution."
}

variable "nrt_custom_details" {
  type        = map(string)
  default     = {}
  nullable    = false
  description = "Custom details for NRT rule."
}

variable "nrt_suppression_enabled" {
  type        = bool
  default     = false
  description = "Enable suppression for NRT rule."
}

variable "nrt_suppression_duration" {
  type        = string
  default     = "PT5H"
  description = "Suppression duration."
}

variable "nrt_tactics" {
  type        = list(string)
  default     = []
  nullable    = false
  description = "MITRE ATT&CK tactics."
}

variable "nrt_techniques" {
  type        = list(string)
  default     = []
  nullable    = false
  description = "MITRE ATT&CK techniques."
}

variable "nrt_event_grouping" {
  type = object({
    aggregation_method = string
  })
  default     = null
  description = <<EOT
Event grouping configuration, or null to leave it unset.
- `aggregation_method`: `AlertPerResult` or `SingleAlert`.
EOT

  validation {
    condition     = var.nrt_event_grouping == null ? true : contains(["AlertPerResult", "SingleAlert"], try(var.nrt_event_grouping.aggregation_method, ""))
    error_message = "nrt_event_grouping.aggregation_method must be AlertPerResult or SingleAlert."
  }
}

variable "nrt_alert_details_override" {
  type = object({
    description_format   = optional(string)
    display_name_format  = optional(string)
    severity_column_name = optional(string)
    tactics_column_name  = optional(string)
    dynamic_properties = optional(list(object({
      name  = string
      value = string
    })), [])
  })
  default     = null
  description = <<EOT
Alert details override configuration, or null to leave it unset. All attributes are optional:
- `description_format`, `display_name_format`: format strings for the alert.
- `severity_column_name`, `tactics_column_name`: query columns to read severity and tactics from.
- `dynamic_properties`: list of `name` / `value` pairs. Default `[]`.
EOT
}

variable "nrt_entity_mappings" {
  type = list(object({
    entity_type = string
    field_mappings = list(object({
      identifier  = string
      column_name = string
    }))
  }))
  default     = []
  nullable    = false
  description = <<EOT
Entity mappings configuration. Each entry:
- `entity_type`: Sentinel entity type, for example `Account` or `IP`.
- `field_mappings`: list of `identifier` (entity identifier) and `column_name` (query column).
EOT
}

variable "nrt_sentinel_entity_mappings" {
  type = list(object({
    column_name = string
  }))
  default     = []
  nullable    = false
  description = <<EOT
Sentinel entity mappings. Each entry:
- `column_name`: query column that holds the Sentinel entity.
EOT
}

variable "nrt_incident_configuration" {
  type        = any
  default     = null
  description = "Incident configuration."
}

##-----------------------------------------------------------------------------
# Scheduled Alert Rule Variables (DEFAULTS ON)
##-----------------------------------------------------------------------------
variable "enable_scheduled_rule" {
  type        = bool
  default     = true
  description = "Enable Scheduled alert rule."
}

variable "scheduled_display_name" {
  type        = string
  default     = "Azure Activity - Privileged Ops / Security Sensitive Changes"
  description = "Display name for Scheduled rule."
}

variable "scheduled_severity" {
  type        = string
  default     = "Medium"
  description = "Severity for Scheduled rule."

  validation {
    condition     = var.scheduled_severity == null ? true : contains(["High", "Medium", "Low", "Informational"], var.scheduled_severity)
    error_message = "scheduled_severity must be High, Medium, Low or Informational."
  }
}

variable "scheduled_query" {
  type        = string
  default     = <<-KQL
    AzureActivity
    | where OperationNameValue has_any (
      "Microsoft.Authorization/roleAssignments/write",
      "Microsoft.Authorization/roleAssignments/delete",
      "Microsoft.Authorization/policyAssignments/write",
      "Microsoft.Resources/subscriptions/resourceGroups/delete",
      "Microsoft.Network/networkSecurityGroups/securityRules/write",
      "Microsoft.Network/publicIPAddresses/write"
    )
    | project
        TimeGenerated,
        Caller,
        OperationNameValue,
        ResourceGroup,
        ResourceId,
        ActivityStatusValue,
        SubscriptionId
  KQL
  description = "KQL query for Scheduled rule."
}

variable "scheduled_template_guid" {
  type        = string
  default     = null
  description = "Scheduled template GUID."

  validation {
    condition     = var.scheduled_template_guid == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.scheduled_template_guid))
    error_message = "scheduled_template_guid must be a GUID or null."
  }
}

variable "scheduled_template_version" {
  type        = string
  default     = null
  description = "Scheduled template version."
}

variable "scheduled_description" {
  type        = string
  default     = "Detects privileged/critical Azure control-plane changes from AzureActivity."
  description = "Description for Scheduled rule."
}

variable "scheduled_enabled" {
  type        = bool
  default     = true
  description = "Enable Scheduled rule execution."
}

variable "scheduled_query_frequency" {
  type        = string
  default     = "PT5M"
  description = "Query frequency."
}

variable "scheduled_query_period" {
  type        = string
  default     = "PT1H"
  description = "Query period."
}

variable "scheduled_trigger_operator" {
  type        = string
  default     = "GreaterThan"
  description = "Trigger operator."

  validation {
    condition     = var.scheduled_trigger_operator == null ? true : contains(["Equal", "GreaterThan", "LessThan", "NotEqual"], var.scheduled_trigger_operator)
    error_message = "scheduled_trigger_operator must be Equal, GreaterThan, LessThan or NotEqual."
  }
}

variable "scheduled_trigger_threshold" {
  type        = number
  default     = 0
  description = "Trigger threshold."
}

variable "scheduled_suppression_enabled" {
  type        = bool
  default     = false
  description = "Enable suppression."
}

variable "scheduled_suppression_duration" {
  type        = string
  default     = "PT1H"
  description = "Suppression duration."
}

variable "scheduled_custom_details" {
  type = map(string)
  default = {
    operation = "OperationNameValue"
    caller    = "Caller"
    rg        = "ResourceGroup"
  }
  description = "Custom details."
}

variable "scheduled_tactics" {
  type        = list(string)
  default     = ["PrivilegeEscalation", "DefenseEvasion", "Impact"]
  description = "MITRE ATT&CK tactics."
}

variable "scheduled_techniques" {
  type        = list(string)
  default     = ["T1098", "T1562", "T1485"]
  description = "MITRE ATT&CK techniques."
}

variable "scheduled_event_grouping" {
  type = object({
    aggregation_method = string
  })
  default     = null
  description = <<EOT
Event grouping configuration, or null to leave it unset.
- `aggregation_method`: `AlertPerResult` or `SingleAlert`.
EOT

  validation {
    condition     = var.scheduled_event_grouping == null ? true : contains(["AlertPerResult", "SingleAlert"], try(var.scheduled_event_grouping.aggregation_method, ""))
    error_message = "scheduled_event_grouping.aggregation_method must be AlertPerResult or SingleAlert."
  }
}

variable "scheduled_alert_details_override" {
  type = object({
    description_format   = optional(string)
    display_name_format  = optional(string)
    severity_column_name = optional(string)
    tactics_column_name  = optional(string)
    dynamic_properties = optional(list(object({
      name  = string
      value = string
    })), [])
  })
  default     = null
  description = <<EOT
Alert details override configuration, or null to leave it unset. All attributes are optional:
- `description_format`, `display_name_format`: format strings for the alert.
- `severity_column_name`, `tactics_column_name`: query columns to read severity and tactics from.
- `dynamic_properties`: list of `name` / `value` pairs. Default `[]`.
EOT
}

variable "scheduled_entity_mappings" {
  type = list(object({
    entity_type = string
    field_mappings = list(object({
      identifier  = string
      column_name = string
    }))
  }))
  default     = []
  nullable    = false
  description = <<EOT
Entity mappings configuration. Each entry:
- `entity_type`: Sentinel entity type, for example `Account` or `IP`.
- `field_mappings`: list of `identifier` (entity identifier) and `column_name` (query column).
EOT
}

variable "scheduled_sentinel_entity_mappings" {
  type = list(object({
    column_name = string
  }))
  default     = []
  nullable    = false
  description = <<EOT
Sentinel entity mappings. Each entry:
- `column_name`: query column that holds the Sentinel entity.
EOT
}

variable "scheduled_incident_configuration" {
  type        = any
  default     = null
  description = "Incident configuration."
}

##-----------------------------------------------------------------------------
# Threat Intelligence Rule Variables (kept OFF)
##-----------------------------------------------------------------------------
variable "enable_threat_intelligence_rule" {
  type        = bool
  default     = false
  description = "Enable Threat Intelligence rule."
}

variable "threat_intelligence_template_guid" {
  type        = string
  default     = "0dd422ee-e6af-4204-b219-f59ac172e4c6"
  description = "Threat Intelligence template GUID."

  validation {
    condition     = var.threat_intelligence_template_guid == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.threat_intelligence_template_guid))
    error_message = "threat_intelligence_template_guid must be a GUID or null."
  }
}

variable "threat_intelligence_enabled" {
  type        = bool
  default     = false
  description = "Enable Threat Intelligence execution."
}

##-----------------------------------------------------------------------------
# Automation Rule Variables (kept OFF)
##-----------------------------------------------------------------------------
variable "enable_automation_rule" {
  type        = bool
  default     = false
  description = "Enable Automation rule."
}

variable "automation_rule_name" {
  type        = string
  default     = null
  description = "Automation rule name (UUID format)."

  validation {
    condition     = var.automation_rule_name == null ? true : can(regex("^[0-9a-fA-F]{8}-([0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$", var.automation_rule_name))
    error_message = "automation_rule_name must be a GUID or null."
  }
}

variable "automation_display_name" {
  type        = string
  default     = "Automation Rule"
  description = "Automation rule display name."
}

variable "automation_order" {
  type        = number
  default     = 1
  description = "Automation rule order."
}

variable "automation_enabled" {
  type        = bool
  default     = false
  description = "Enable automation rule."
}

variable "automation_expiration" {
  type        = string
  default     = null
  description = "Automation rule expiration date."
}

variable "automation_triggers_on" {
  type        = string
  default     = "Incidents"
  description = "What triggers the automation."

  validation {
    condition     = var.automation_triggers_on == null ? true : contains(["Alerts", "Incidents"], var.automation_triggers_on)
    error_message = "automation_triggers_on must be Alerts or Incidents."
  }
}

variable "automation_triggers_when" {
  type        = string
  default     = "Created"
  description = "When to trigger automation."

  validation {
    condition     = var.automation_triggers_when == null ? true : contains(["Created", "Updated"], var.automation_triggers_when)
    error_message = "automation_triggers_when must be Created or Updated."
  }
}

variable "automation_condition_json" {
  type        = string
  default     = null
  description = "Condition JSON for automation rule."
}

variable "automation_action_incidents" {
  type = list(object({
    order                  = number
    status                 = optional(string)
    severity               = optional(string)
    owner_id               = optional(string)
    labels                 = optional(list(string))
    classification         = optional(string)
    classification_comment = optional(string)
  }))
  default     = []
  nullable    = false
  description = <<EOT
Incident actions of the automation rule. Each entry:
- `order`: position of the action in the rule.
- `status`: `Active`, `Closed` or `New`. Optional.
- `severity`: `High`, `Medium`, `Low` or `Informational`. Optional.
- `owner_id`: object ID of the user or group to assign. Optional.
- `labels`: labels to add. Optional.
- `classification`: closing classification, required when `status = "Closed"`. Optional.
- `classification_comment`: comment for the classification. Optional.
EOT

  validation {
    condition = alltrue([
      for a in var.automation_action_incidents : (
        (a.status == null || contains(["Active", "Closed", "New"], coalesce(a.status, "x"))) &&
        (a.severity == null || contains(["High", "Medium", "Low", "Informational"], coalesce(a.severity, "x"))) &&
        (a.classification == null || contains([
          "Undetermined",
          "BenignPositive_SuspiciousButExpected",
          "FalsePositive_IncorrectAlertLogic",
          "FalsePositive_InaccurateData",
          "TruePositive_SuspiciousActivity",
        ], coalesce(a.classification, "x")))
      )
    ])
    error_message = "automation_action_incidents: status must be Active, Closed or New; severity High, Medium, Low or Informational; classification one of Undetermined, BenignPositive_SuspiciousButExpected, FalsePositive_IncorrectAlertLogic, FalsePositive_InaccurateData, TruePositive_SuspiciousActivity."
  }
}

variable "automation_action_tasks" {
  type = list(object({
    order       = number
    title       = string
    description = optional(string)
  }))
  default     = []
  nullable    = false
  description = <<EOT
Task actions of the automation rule. Each entry:
- `order`: position of the action in the rule.
- `title`: task title.
- `description`: task description. Optional.
Azure rejects a rule whose only actions are tasks, so set `automation_action_incidents` or
`automation_action_playbooks` too.
EOT

  validation {
    condition     = length(var.automation_action_tasks) == 0 || length(var.automation_action_incidents) > 0 || length(var.automation_action_playbooks) > 0
    error_message = "automation_action_tasks needs at least one entry in automation_action_incidents or automation_action_playbooks: Azure rejects an automation rule with only incident task actions."
  }
}

variable "automation_action_playbooks" {
  type = list(object({
    logic_app_id = string
    order        = number
    tenant_id    = optional(string)
  }))
  default     = []
  nullable    = false
  description = <<EOT
Playbook actions of the automation rule. Each entry:
- `logic_app_id`: resource ID of the Logic App to run.
- `order`: position of the action in the rule.
- `tenant_id`: tenant of the Logic App. Optional, defaults to the provider's tenant.
EOT
}

##-----------------------------------------------------------------------------
# Role assignments (standard interface)
##-----------------------------------------------------------------------------
variable "role_assignments" {
  type = map(object({
    role_definition_id_or_name             = string
    principal_id                           = string
    description                            = optional(string, null)
    skip_service_principal_aad_check       = optional(bool, false)
    condition                              = optional(string, null)
    condition_version                      = optional(string, null)
    delegated_managed_identity_resource_id = optional(string, null)
    principal_type                         = optional(string, null)
  }))
  default     = {}
  nullable    = false
  description = <<EOT
Role assignments on the Log Analytics workspace Sentinel is onboarded to, for example
`Microsoft Sentinel Reader` or `Microsoft Sentinel Responder`. The map key is arbitrary. Each entry:
- `role_definition_id_or_name`: role name, or a role definition resource ID.
- `principal_id`: object ID of the user, group or service principal.
- `description`: description of the assignment. Optional.
- `skip_service_principal_aad_check`: skip the Entra ID check for a new service principal. Default `false`.
- `condition`, `condition_version`: ABAC condition and its version (`2.0`). Optional.
- `delegated_managed_identity_resource_id`: for cross-tenant scenarios. Optional.
- `principal_type`: `User`, `Group` or `ServicePrincipal`. Optional.
EOT

  validation {
    condition = alltrue([
      for ra in var.role_assignments : ra.principal_type == null || contains(["User", "Group", "ServicePrincipal"], coalesce(ra.principal_type, "x"))
    ])
    error_message = "role_assignments[*].principal_type must be User, Group, ServicePrincipal or null."
  }

  validation {
    condition = alltrue([
      for ra in var.role_assignments : ra.condition_version == null || contains(["2.0"], coalesce(ra.condition_version, "x"))
    ])
    error_message = "role_assignments[*].condition_version must be 2.0 or null."
  }
}

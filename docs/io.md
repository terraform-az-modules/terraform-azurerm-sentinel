## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_labels"></a> [labels](#module\_labels) | terraform-az-modules/tags/azurerm | 1.0.2 |

## Resources

| Name | Type |
|------|------|
| [azurerm_role_assignment.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/role_assignment) | resource |
| [azurerm_sentinel_alert_rule_fusion.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_alert_rule_fusion) | resource |
| [azurerm_sentinel_alert_rule_machine_learning_behavior_analytics.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_alert_rule_machine_learning_behavior_analytics) | resource |
| [azurerm_sentinel_alert_rule_ms_security_incident.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_alert_rule_ms_security_incident) | resource |
| [azurerm_sentinel_alert_rule_nrt.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_alert_rule_nrt) | resource |
| [azurerm_sentinel_alert_rule_scheduled.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_alert_rule_scheduled) | resource |
| [azurerm_sentinel_alert_rule_threat_intelligence.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_alert_rule_threat_intelligence) | resource |
| [azurerm_sentinel_automation_rule.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_automation_rule) | resource |
| [azurerm_sentinel_data_connector_azure_active_directory.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_azure_active_directory) | resource |
| [azurerm_sentinel_data_connector_azure_advanced_threat_protection.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_azure_advanced_threat_protection) | resource |
| [azurerm_sentinel_data_connector_azure_security_center.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_azure_security_center) | resource |
| [azurerm_sentinel_data_connector_dynamics_365.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_dynamics_365) | resource |
| [azurerm_sentinel_data_connector_iot.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_iot) | resource |
| [azurerm_sentinel_data_connector_microsoft_cloud_app_security.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_microsoft_cloud_app_security) | resource |
| [azurerm_sentinel_data_connector_microsoft_defender_advanced_threat_protection.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_microsoft_defender_advanced_threat_protection) | resource |
| [azurerm_sentinel_data_connector_microsoft_threat_intelligence.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_microsoft_threat_intelligence) | resource |
| [azurerm_sentinel_data_connector_microsoft_threat_protection.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_microsoft_threat_protection) | resource |
| [azurerm_sentinel_data_connector_office_365.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_office_365) | resource |
| [azurerm_sentinel_data_connector_office_365_project.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_office_365_project) | resource |
| [azurerm_sentinel_data_connector_office_atp.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_office_atp) | resource |
| [azurerm_sentinel_data_connector_office_irm.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_office_irm) | resource |
| [azurerm_sentinel_data_connector_office_power_bi.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_office_power_bi) | resource |
| [azurerm_sentinel_data_connector_threat_intelligence.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_threat_intelligence) | resource |
| [azurerm_sentinel_data_connector_threat_intelligence_taxii.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_data_connector_threat_intelligence_taxii) | resource |
| [azurerm_sentinel_log_analytics_workspace_onboarding.main](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/sentinel_log_analytics_workspace_onboarding) | resource |
| [random_uuid.automation_rule](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/uuid) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_automation_action_incidents"></a> [automation\_action\_incidents](#input\_automation\_action\_incidents) | Incident actions of the automation rule. Each entry:<br/>- `order`: position of the action in the rule.<br/>- `status`: `Active`, `Closed` or `New`. Optional.<br/>- `severity`: `High`, `Medium`, `Low` or `Informational`. Optional.<br/>- `owner_id`: object ID of the user or group to assign. Optional.<br/>- `labels`: labels to add. Optional.<br/>- `classification`: closing classification, required when `status = "Closed"`. Optional.<br/>- `classification_comment`: comment for the classification. Optional. | <pre>list(object({<br/>    order                  = number<br/>    status                 = optional(string)<br/>    severity               = optional(string)<br/>    owner_id               = optional(string)<br/>    labels                 = optional(list(string))<br/>    classification         = optional(string)<br/>    classification_comment = optional(string)<br/>  }))</pre> | `[]` | no |
| <a name="input_automation_action_playbooks"></a> [automation\_action\_playbooks](#input\_automation\_action\_playbooks) | Playbook actions of the automation rule. Each entry:<br/>- `logic_app_id`: resource ID of the Logic App to run.<br/>- `order`: position of the action in the rule.<br/>- `tenant_id`: tenant of the Logic App. Optional, defaults to the provider's tenant. | <pre>list(object({<br/>    logic_app_id = string<br/>    order        = number<br/>    tenant_id    = optional(string)<br/>  }))</pre> | `[]` | no |
| <a name="input_automation_action_tasks"></a> [automation\_action\_tasks](#input\_automation\_action\_tasks) | Task actions of the automation rule. Each entry:<br/>- `order`: position of the action in the rule.<br/>- `title`: task title.<br/>- `description`: task description. Optional.<br/>Azure rejects a rule whose only actions are tasks, so set `automation_action_incidents` or<br/>`automation_action_playbooks` too. | <pre>list(object({<br/>    order       = number<br/>    title       = string<br/>    description = optional(string)<br/>  }))</pre> | `[]` | no |
| <a name="input_automation_condition_json"></a> [automation\_condition\_json](#input\_automation\_condition\_json) | Condition JSON for automation rule. | `string` | `null` | no |
| <a name="input_automation_display_name"></a> [automation\_display\_name](#input\_automation\_display\_name) | Automation rule display name. | `string` | `"Automation Rule"` | no |
| <a name="input_automation_enabled"></a> [automation\_enabled](#input\_automation\_enabled) | Enable automation rule. | `bool` | `false` | no |
| <a name="input_automation_expiration"></a> [automation\_expiration](#input\_automation\_expiration) | Automation rule expiration date. | `string` | `null` | no |
| <a name="input_automation_order"></a> [automation\_order](#input\_automation\_order) | Automation rule order. | `number` | `1` | no |
| <a name="input_automation_rule_name"></a> [automation\_rule\_name](#input\_automation\_rule\_name) | Automation rule name (UUID format). | `string` | `null` | no |
| <a name="input_automation_triggers_on"></a> [automation\_triggers\_on](#input\_automation\_triggers\_on) | What triggers the automation. | `string` | `"Incidents"` | no |
| <a name="input_automation_triggers_when"></a> [automation\_triggers\_when](#input\_automation\_triggers\_when) | When to trigger automation. | `string` | `"Created"` | no |
| <a name="input_custom_name"></a> [custom\_name](#input\_custom\_name) | Override default naming convention | `string` | `null` | no |
| <a name="input_deployment_mode"></a> [deployment\_mode](#input\_deployment\_mode) | Specifies how the infrastructure/resource is deployed. | `string` | `"terraform"` | no |
| <a name="input_enable"></a> [enable](#input\_enable) | Set to false to prevent the module from creating any resources. | `bool` | `true` | no |
| <a name="input_enable_aad_connector"></a> [enable\_aad\_connector](#input\_enable\_aad\_connector) | Enable Azure Active Directory data connector (often locked by Defender portal primary workspace). | `bool` | `false` | no |
| <a name="input_enable_aatp_connector"></a> [enable\_aatp\_connector](#input\_enable\_aatp\_connector) | Enable Azure Advanced Threat Protection / Defender for Identity data connector. | `bool` | `false` | no |
| <a name="input_enable_asc_connector"></a> [enable\_asc\_connector](#input\_enable\_asc\_connector) | Enable Azure Security Center / Defender for Cloud data connector. | `bool` | `true` | no |
| <a name="input_enable_automation_rule"></a> [enable\_automation\_rule](#input\_enable\_automation\_rule) | Enable Automation rule. | `bool` | `false` | no |
| <a name="input_enable_dynamics_connector"></a> [enable\_dynamics\_connector](#input\_enable\_dynamics\_connector) | Enable Dynamics 365 data connector. | `bool` | `false` | no |
| <a name="input_enable_fusion_rule"></a> [enable\_fusion\_rule](#input\_enable\_fusion\_rule) | Enable Fusion alert rule. | `bool` | `false` | no |
| <a name="input_enable_iot_connector"></a> [enable\_iot\_connector](#input\_enable\_iot\_connector) | Enable IoT data connector. | `bool` | `false` | no |
| <a name="input_enable_mcas_connector"></a> [enable\_mcas\_connector](#input\_enable\_mcas\_connector) | Enable Microsoft Cloud App Security / Defender for Cloud Apps data connector. | `bool` | `false` | no |
| <a name="input_enable_mdatp_connector"></a> [enable\_mdatp\_connector](#input\_enable\_mdatp\_connector) | Enable Microsoft Defender for Endpoint (MDATP) data connector. | `bool` | `false` | no |
| <a name="input_enable_ml_behavior_analytics_rule"></a> [enable\_ml\_behavior\_analytics\_rule](#input\_enable\_ml\_behavior\_analytics\_rule) | Enable ML Behavior Analytics rule. | `bool` | `false` | no |
| <a name="input_enable_ms_security_incident_rule"></a> [enable\_ms\_security\_incident\_rule](#input\_enable\_ms\_security\_incident\_rule) | Enable MS Security Incident rule. | `bool` | `false` | no |
| <a name="input_enable_mti_connector"></a> [enable\_mti\_connector](#input\_enable\_mti\_connector) | Enable Microsoft Threat Intelligence data connector. | `bool` | `true` | no |
| <a name="input_enable_mtp_connector"></a> [enable\_mtp\_connector](#input\_enable\_mtp\_connector) | Enable Microsoft Threat Protection / Defender XDR data connector. | `bool` | `false` | no |
| <a name="input_enable_nrt_rule"></a> [enable\_nrt\_rule](#input\_enable\_nrt\_rule) | Enable NRT alert rule. | `bool` | `false` | no |
| <a name="input_enable_office365_connector"></a> [enable\_office365\_connector](#input\_enable\_office365\_connector) | Enable Office 365 data connector. | `bool` | `false` | no |
| <a name="input_enable_office365_project_connector"></a> [enable\_office365\_project\_connector](#input\_enable\_office365\_project\_connector) | Enable Office 365 Project data connector. | `bool` | `false` | no |
| <a name="input_enable_office_atp_connector"></a> [enable\_office\_atp\_connector](#input\_enable\_office\_atp\_connector) | Enable Office ATP data connector. | `bool` | `false` | no |
| <a name="input_enable_office_irm_connector"></a> [enable\_office\_irm\_connector](#input\_enable\_office\_irm\_connector) | Enable Office IRM data connector. | `bool` | `false` | no |
| <a name="input_enable_office_powerbi_connector"></a> [enable\_office\_powerbi\_connector](#input\_enable\_office\_powerbi\_connector) | Enable Office Power BI data connector. | `bool` | `false` | no |
| <a name="input_enable_scheduled_rule"></a> [enable\_scheduled\_rule](#input\_enable\_scheduled\_rule) | Enable Scheduled alert rule. | `bool` | `true` | no |
| <a name="input_enable_threat_intelligence_rule"></a> [enable\_threat\_intelligence\_rule](#input\_enable\_threat\_intelligence\_rule) | Enable Threat Intelligence rule. | `bool` | `false` | no |
| <a name="input_enable_ti_connector"></a> [enable\_ti\_connector](#input\_enable\_ti\_connector) | Enable Threat Intelligence data connector (often requires tenant admin roles). | `bool` | `false` | no |
| <a name="input_enable_ti_taxii_connector"></a> [enable\_ti\_taxii\_connector](#input\_enable\_ti\_taxii\_connector) | Enable Threat Intelligence TAXII data connector. | `bool` | `false` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment (e.g. `prod`, `dev`, `staging`). | `string` | `"dev"` | no |
| <a name="input_extra_tags"></a> [extra\_tags](#input\_extra\_tags) | Extra tags to apply to resources. | `map(string)` | `{}` | no |
| <a name="input_fusion_alert_rule_template_guid"></a> [fusion\_alert\_rule\_template\_guid](#input\_fusion\_alert\_rule\_template\_guid) | Fusion alert rule template GUID. | `string` | `"f71aba3d-28fb-450b-b192-4e76a83015c8"` | no |
| <a name="input_fusion_enabled"></a> [fusion\_enabled](#input\_fusion\_enabled) | Enable fusion rule execution. | `bool` | `false` | no |
| <a name="input_fusion_sources"></a> [fusion\_sources](#input\_fusion\_sources) | Fusion rule sources configuration. Each entry:<br/>- `name`: source name, for example `Anomalies` or `Alert providers`.<br/>- `enabled`: whether the source is used. Default `true`.<br/>- `sub_types`: list of sub types, each with `name`, `enabled` (default `true`) and<br/>  `severities_allowed` (any of High, Medium, Low, Informational). Default `[]`. | <pre>list(object({<br/>    name    = string<br/>    enabled = optional(bool, true)<br/>    sub_types = optional(list(object({<br/>      name               = string<br/>      enabled            = optional(bool, true)<br/>      severities_allowed = list(string)<br/>    })), [])<br/>  }))</pre> | `[]` | no |
| <a name="input_label_order"></a> [label\_order](#input\_label\_order) | Order of labels used to construct resource names or tags. | `list(any)` | <pre>[<br/>  "name",<br/>  "environment",<br/>  "location"<br/>]</pre> | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region for resources. | `string` | `"centralus"` | no |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | The resource ID of the Log Analytics Workspace where Sentinel is deployed. | `string` | n/a | yes |
| <a name="input_managedby"></a> [managedby](#input\_managedby) | ManagedBy, eg 'terraform-az-modules'. | `string` | `"terraform-az-modules"` | no |
| <a name="input_mcas_alerts_enabled"></a> [mcas\_alerts\_enabled](#input\_mcas\_alerts\_enabled) | Enable alerts for Microsoft Cloud App Security connector (relevant only if enable\_mcas\_connector=true). | `bool` | `false` | no |
| <a name="input_mcas_discovery_logs_enabled"></a> [mcas\_discovery\_logs\_enabled](#input\_mcas\_discovery\_logs\_enabled) | Enable discovery logs for Microsoft Cloud App Security connector (relevant only if enable\_mcas\_connector=true). | `bool` | `false` | no |
| <a name="input_ml_behavior_analytics_enabled"></a> [ml\_behavior\_analytics\_enabled](#input\_ml\_behavior\_analytics\_enabled) | Enable ML Behavior Analytics execution. | `bool` | `false` | no |
| <a name="input_ml_behavior_analytics_template_guid"></a> [ml\_behavior\_analytics\_template\_guid](#input\_ml\_behavior\_analytics\_template\_guid) | ML Behavior Analytics template GUID. | `string` | `"737a2ce1-70a3-4968-9e90-3e6aca836abf"` | no |
| <a name="input_ms_security_description"></a> [ms\_security\_description](#input\_ms\_security\_description) | Description for MS Security Incident rule. | `string` | `null` | no |
| <a name="input_ms_security_display_name"></a> [ms\_security\_display\_name](#input\_ms\_security\_display\_name) | Display name for MS Security Incident rule. | `string` | `"MS Security Incident Alert Rule"` | no |
| <a name="input_ms_security_display_name_exclude_filter"></a> [ms\_security\_display\_name\_exclude\_filter](#input\_ms\_security\_display\_name\_exclude\_filter) | Display name exclude filter. | `list(string)` | `[]` | no |
| <a name="input_ms_security_display_name_filter"></a> [ms\_security\_display\_name\_filter](#input\_ms\_security\_display\_name\_filter) | Display name filter. | `list(string)` | `[]` | no |
| <a name="input_ms_security_enabled"></a> [ms\_security\_enabled](#input\_ms\_security\_enabled) | Enable MS Security Incident execution. | `bool` | `false` | no |
| <a name="input_ms_security_product_filter"></a> [ms\_security\_product\_filter](#input\_ms\_security\_product\_filter) | Product filter for MS Security Incident. | `string` | `"Microsoft Cloud App Security"` | no |
| <a name="input_ms_security_severity_filter"></a> [ms\_security\_severity\_filter](#input\_ms\_security\_severity\_filter) | Severity filter for MS Security Incident. | `list(string)` | <pre>[<br/>  "High",<br/>  "Medium"<br/>]</pre> | no |
| <a name="input_ms_security_template_guid"></a> [ms\_security\_template\_guid](#input\_ms\_security\_template\_guid) | MS Security template GUID. | `string` | `null` | no |
| <a name="input_mti_lookback_date"></a> [mti\_lookback\_date](#input\_mti\_lookback\_date) | Lookback date for Microsoft Threat Intelligence connector (ISO 8601). | `string` | `"1970-01-01T00:00:00Z"` | no |
| <a name="input_name"></a> [name](#input\_name) | Name (e.g. `app` or `cluster`). | `string` | `"core"` | no |
| <a name="input_nrt_alert_details_override"></a> [nrt\_alert\_details\_override](#input\_nrt\_alert\_details\_override) | Alert details override configuration, or null to leave it unset. All attributes are optional:<br/>- `description_format`, `display_name_format`: format strings for the alert.<br/>- `severity_column_name`, `tactics_column_name`: query columns to read severity and tactics from.<br/>- `dynamic_properties`: list of `name` / `value` pairs. Default `[]`. | <pre>object({<br/>    description_format   = optional(string)<br/>    display_name_format  = optional(string)<br/>    severity_column_name = optional(string)<br/>    tactics_column_name  = optional(string)<br/>    dynamic_properties = optional(list(object({<br/>      name  = string<br/>      value = string<br/>    })), [])<br/>  })</pre> | `null` | no |
| <a name="input_nrt_custom_details"></a> [nrt\_custom\_details](#input\_nrt\_custom\_details) | Custom details for NRT rule. | `map(string)` | `{}` | no |
| <a name="input_nrt_description"></a> [nrt\_description](#input\_nrt\_description) | Description for NRT rule. | `string` | `null` | no |
| <a name="input_nrt_display_name"></a> [nrt\_display\_name](#input\_nrt\_display\_name) | Display name for NRT rule. | `string` | `"NRT Alert Rule"` | no |
| <a name="input_nrt_enabled"></a> [nrt\_enabled](#input\_nrt\_enabled) | Enable NRT rule execution. | `bool` | `false` | no |
| <a name="input_nrt_entity_mappings"></a> [nrt\_entity\_mappings](#input\_nrt\_entity\_mappings) | Entity mappings configuration. Each entry:<br/>- `entity_type`: Sentinel entity type, for example `Account` or `IP`.<br/>- `field_mappings`: list of `identifier` (entity identifier) and `column_name` (query column). | <pre>list(object({<br/>    entity_type = string<br/>    field_mappings = list(object({<br/>      identifier  = string<br/>      column_name = string<br/>    }))<br/>  }))</pre> | `[]` | no |
| <a name="input_nrt_event_grouping"></a> [nrt\_event\_grouping](#input\_nrt\_event\_grouping) | Event grouping configuration, or null to leave it unset.<br/>- `aggregation_method`: `AlertPerResult` or `SingleAlert`. | <pre>object({<br/>    aggregation_method = string<br/>  })</pre> | `null` | no |
| <a name="input_nrt_incident_configuration"></a> [nrt\_incident\_configuration](#input\_nrt\_incident\_configuration) | Incident configuration. | `any` | `null` | no |
| <a name="input_nrt_query"></a> [nrt\_query](#input\_nrt\_query) | KQL query for NRT rule. | `string` | `""` | no |
| <a name="input_nrt_sentinel_entity_mappings"></a> [nrt\_sentinel\_entity\_mappings](#input\_nrt\_sentinel\_entity\_mappings) | Sentinel entity mappings. Each entry:<br/>- `column_name`: query column that holds the Sentinel entity. | <pre>list(object({<br/>    column_name = string<br/>  }))</pre> | `[]` | no |
| <a name="input_nrt_severity"></a> [nrt\_severity](#input\_nrt\_severity) | Severity for NRT rule. | `string` | `"High"` | no |
| <a name="input_nrt_suppression_duration"></a> [nrt\_suppression\_duration](#input\_nrt\_suppression\_duration) | Suppression duration. | `string` | `"PT5H"` | no |
| <a name="input_nrt_suppression_enabled"></a> [nrt\_suppression\_enabled](#input\_nrt\_suppression\_enabled) | Enable suppression for NRT rule. | `bool` | `false` | no |
| <a name="input_nrt_tactics"></a> [nrt\_tactics](#input\_nrt\_tactics) | MITRE ATT&CK tactics. | `list(string)` | `[]` | no |
| <a name="input_nrt_techniques"></a> [nrt\_techniques](#input\_nrt\_techniques) | MITRE ATT&CK techniques. | `list(string)` | `[]` | no |
| <a name="input_nrt_template_guid"></a> [nrt\_template\_guid](#input\_nrt\_template\_guid) | NRT template GUID. | `string` | `null` | no |
| <a name="input_nrt_template_version"></a> [nrt\_template\_version](#input\_nrt\_template\_version) | NRT template version. | `string` | `null` | no |
| <a name="input_office365_exchange_enabled"></a> [office365\_exchange\_enabled](#input\_office365\_exchange\_enabled) | Enable Exchange logs for Office 365 connector. | `bool` | `false` | no |
| <a name="input_office365_sharepoint_enabled"></a> [office365\_sharepoint\_enabled](#input\_office365\_sharepoint\_enabled) | Enable SharePoint logs for Office 365 connector. | `bool` | `false` | no |
| <a name="input_office365_teams_enabled"></a> [office365\_teams\_enabled](#input\_office365\_teams\_enabled) | Enable Teams logs for Office 365 connector. | `bool` | `false` | no |
| <a name="input_repository"></a> [repository](#input\_repository) | Terraform current module repo | `string` | `"https://github.com/terraform-az-modules/terraform-azurerm-sentinel"` | no |
| <a name="input_resource_position_prefix"></a> [resource\_position\_prefix](#input\_resource\_position\_prefix) | Controls the placement of the resource type keyword (e.g., "vnet", "ddospp") in the resource name.<br/><br/>- If true, the keyword is prepended: "vnet-core-dev".<br/>- If false, the keyword is appended: "core-dev-vnet".<br/><br/>This helps maintain naming consistency based on organizational preferences. | `bool` | `true` | no |
| <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments) | Role assignments on the Log Analytics workspace Sentinel is onboarded to, for example<br/>`Microsoft Sentinel Reader` or `Microsoft Sentinel Responder`. The map key is arbitrary. Each entry:<br/>- `role_definition_id_or_name`: role name, or a role definition resource ID.<br/>- `principal_id`: object ID of the user, group or service principal.<br/>- `description`: description of the assignment. Optional.<br/>- `skip_service_principal_aad_check`: skip the Entra ID check for a new service principal. Default `false`.<br/>- `condition`, `condition_version`: ABAC condition and its version (`2.0`). Optional.<br/>- `delegated_managed_identity_resource_id`: for cross-tenant scenarios. Optional.<br/>- `principal_type`: `User`, `Group` or `ServicePrincipal`. Optional. | <pre>map(object({<br/>    role_definition_id_or_name             = string<br/>    principal_id                           = string<br/>    description                            = optional(string, null)<br/>    skip_service_principal_aad_check       = optional(bool, false)<br/>    condition                              = optional(string, null)<br/>    condition_version                      = optional(string, null)<br/>    delegated_managed_identity_resource_id = optional(string, null)<br/>    principal_type                         = optional(string, null)<br/>  }))</pre> | `{}` | no |
| <a name="input_scheduled_alert_details_override"></a> [scheduled\_alert\_details\_override](#input\_scheduled\_alert\_details\_override) | Alert details override configuration, or null to leave it unset. All attributes are optional:<br/>- `description_format`, `display_name_format`: format strings for the alert.<br/>- `severity_column_name`, `tactics_column_name`: query columns to read severity and tactics from.<br/>- `dynamic_properties`: list of `name` / `value` pairs. Default `[]`. | <pre>object({<br/>    description_format   = optional(string)<br/>    display_name_format  = optional(string)<br/>    severity_column_name = optional(string)<br/>    tactics_column_name  = optional(string)<br/>    dynamic_properties = optional(list(object({<br/>      name  = string<br/>      value = string<br/>    })), [])<br/>  })</pre> | `null` | no |
| <a name="input_scheduled_custom_details"></a> [scheduled\_custom\_details](#input\_scheduled\_custom\_details) | Custom details. | `map(string)` | <pre>{<br/>  "caller": "Caller",<br/>  "operation": "OperationNameValue",<br/>  "rg": "ResourceGroup"<br/>}</pre> | no |
| <a name="input_scheduled_description"></a> [scheduled\_description](#input\_scheduled\_description) | Description for Scheduled rule. | `string` | `"Detects privileged/critical Azure control-plane changes from AzureActivity."` | no |
| <a name="input_scheduled_display_name"></a> [scheduled\_display\_name](#input\_scheduled\_display\_name) | Display name for Scheduled rule. | `string` | `"Azure Activity - Privileged Ops / Security Sensitive Changes"` | no |
| <a name="input_scheduled_enabled"></a> [scheduled\_enabled](#input\_scheduled\_enabled) | Enable Scheduled rule execution. | `bool` | `true` | no |
| <a name="input_scheduled_entity_mappings"></a> [scheduled\_entity\_mappings](#input\_scheduled\_entity\_mappings) | Entity mappings configuration. Each entry:<br/>- `entity_type`: Sentinel entity type, for example `Account` or `IP`.<br/>- `field_mappings`: list of `identifier` (entity identifier) and `column_name` (query column). | <pre>list(object({<br/>    entity_type = string<br/>    field_mappings = list(object({<br/>      identifier  = string<br/>      column_name = string<br/>    }))<br/>  }))</pre> | `[]` | no |
| <a name="input_scheduled_event_grouping"></a> [scheduled\_event\_grouping](#input\_scheduled\_event\_grouping) | Event grouping configuration, or null to leave it unset.<br/>- `aggregation_method`: `AlertPerResult` or `SingleAlert`. | <pre>object({<br/>    aggregation_method = string<br/>  })</pre> | `null` | no |
| <a name="input_scheduled_incident_configuration"></a> [scheduled\_incident\_configuration](#input\_scheduled\_incident\_configuration) | Incident configuration. | `any` | `null` | no |
| <a name="input_scheduled_query"></a> [scheduled\_query](#input\_scheduled\_query) | KQL query for Scheduled rule. | `string` | `"AzureActivity\n| where OperationNameValue has_any (\n  \"Microsoft.Authorization/roleAssignments/write\",\n  \"Microsoft.Authorization/roleAssignments/delete\",\n  \"Microsoft.Authorization/policyAssignments/write\",\n  \"Microsoft.Resources/subscriptions/resourceGroups/delete\",\n  \"Microsoft.Network/networkSecurityGroups/securityRules/write\",\n  \"Microsoft.Network/publicIPAddresses/write\"\n)\n| project\n    TimeGenerated,\n    Caller,\n    OperationNameValue,\n    ResourceGroup,\n    ResourceId,\n    ActivityStatusValue,\n    SubscriptionId\n"` | no |
| <a name="input_scheduled_query_frequency"></a> [scheduled\_query\_frequency](#input\_scheduled\_query\_frequency) | Query frequency. | `string` | `"PT5M"` | no |
| <a name="input_scheduled_query_period"></a> [scheduled\_query\_period](#input\_scheduled\_query\_period) | Query period. | `string` | `"PT1H"` | no |
| <a name="input_scheduled_sentinel_entity_mappings"></a> [scheduled\_sentinel\_entity\_mappings](#input\_scheduled\_sentinel\_entity\_mappings) | Sentinel entity mappings. Each entry:<br/>- `column_name`: query column that holds the Sentinel entity. | <pre>list(object({<br/>    column_name = string<br/>  }))</pre> | `[]` | no |
| <a name="input_scheduled_severity"></a> [scheduled\_severity](#input\_scheduled\_severity) | Severity for Scheduled rule. | `string` | `"Medium"` | no |
| <a name="input_scheduled_suppression_duration"></a> [scheduled\_suppression\_duration](#input\_scheduled\_suppression\_duration) | Suppression duration. | `string` | `"PT1H"` | no |
| <a name="input_scheduled_suppression_enabled"></a> [scheduled\_suppression\_enabled](#input\_scheduled\_suppression\_enabled) | Enable suppression. | `bool` | `false` | no |
| <a name="input_scheduled_tactics"></a> [scheduled\_tactics](#input\_scheduled\_tactics) | MITRE ATT&CK tactics. | `list(string)` | <pre>[<br/>  "PrivilegeEscalation",<br/>  "DefenseEvasion",<br/>  "Impact"<br/>]</pre> | no |
| <a name="input_scheduled_techniques"></a> [scheduled\_techniques](#input\_scheduled\_techniques) | MITRE ATT&CK techniques. | `list(string)` | <pre>[<br/>  "T1098",<br/>  "T1562",<br/>  "T1485"<br/>]</pre> | no |
| <a name="input_scheduled_template_guid"></a> [scheduled\_template\_guid](#input\_scheduled\_template\_guid) | Scheduled template GUID. | `string` | `null` | no |
| <a name="input_scheduled_template_version"></a> [scheduled\_template\_version](#input\_scheduled\_template\_version) | Scheduled template version. | `string` | `null` | no |
| <a name="input_scheduled_trigger_operator"></a> [scheduled\_trigger\_operator](#input\_scheduled\_trigger\_operator) | Trigger operator. | `string` | `"GreaterThan"` | no |
| <a name="input_scheduled_trigger_threshold"></a> [scheduled\_trigger\_threshold](#input\_scheduled\_trigger\_threshold) | Trigger threshold. | `number` | `0` | no |
| <a name="input_subscription_id"></a> [subscription\_id](#input\_subscription\_id) | The Azure subscription ID. | `string` | n/a | yes |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | The Azure AD tenant ID. | `string` | n/a | yes |
| <a name="input_threat_intelligence_enabled"></a> [threat\_intelligence\_enabled](#input\_threat\_intelligence\_enabled) | Enable Threat Intelligence execution. | `bool` | `false` | no |
| <a name="input_threat_intelligence_template_guid"></a> [threat\_intelligence\_template\_guid](#input\_threat\_intelligence\_template\_guid) | Threat Intelligence template GUID. | `string` | `"0dd422ee-e6af-4204-b219-f59ac172e4c6"` | no |
| <a name="input_ti_lookback_date"></a> [ti\_lookback\_date](#input\_ti\_lookback\_date) | Lookback date for Threat Intelligence connector (ISO 8601). | `string` | `"1970-01-01T00:00:00Z"` | no |
| <a name="input_ti_taxii_api_root_url"></a> [ti\_taxii\_api\_root\_url](#input\_ti\_taxii\_api\_root\_url) | API root URL for TAXII server. | `string` | `""` | no |
| <a name="input_ti_taxii_collection_id"></a> [ti\_taxii\_collection\_id](#input\_ti\_taxii\_collection\_id) | Collection ID for TAXII feed. | `string` | `""` | no |
| <a name="input_ti_taxii_display_name"></a> [ti\_taxii\_display\_name](#input\_ti\_taxii\_display\_name) | Display name for TAXII connector. | `string` | `null` | no |
| <a name="input_ti_taxii_lookback_date"></a> [ti\_taxii\_lookback\_date](#input\_ti\_taxii\_lookback\_date) | Lookback date for TAXII connector (ISO 8601). | `string` | `"1970-01-01T00:00:00Z"` | no |
| <a name="input_ti_taxii_password"></a> [ti\_taxii\_password](#input\_ti\_taxii\_password) | Password for TAXII authentication. | `string` | `""` | no |
| <a name="input_ti_taxii_polling_frequency"></a> [ti\_taxii\_polling\_frequency](#input\_ti\_taxii\_polling\_frequency) | Polling frequency for TAXII connector (OnceAMinute, OnceAnHour, OnceADay). | `string` | `"OnceAnHour"` | no |
| <a name="input_ti_taxii_user_name"></a> [ti\_taxii\_user\_name](#input\_ti\_taxii\_user\_name) | Username for TAXII authentication. | `string` | `""` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_aad_connector_id"></a> [aad\_connector\_id](#output\_aad\_connector\_id) | The ID of the Azure Active Directory Data Connector |
| <a name="output_aatp_connector_id"></a> [aatp\_connector\_id](#output\_aatp\_connector\_id) | The ID of the Azure Advanced Threat Protection Data Connector |
| <a name="output_asc_connector_id"></a> [asc\_connector\_id](#output\_asc\_connector\_id) | The ID of the Azure Security Center Data Connector |
| <a name="output_dynamics_connector_id"></a> [dynamics\_connector\_id](#output\_dynamics\_connector\_id) | The ID of the Dynamics 365 Data Connector |
| <a name="output_iot_connector_id"></a> [iot\_connector\_id](#output\_iot\_connector\_id) | The ID of the IoT Data Connector |
| <a name="output_mcas_connector_id"></a> [mcas\_connector\_id](#output\_mcas\_connector\_id) | The ID of the Microsoft Cloud App Security Data Connector |
| <a name="output_mdatp_connector_id"></a> [mdatp\_connector\_id](#output\_mdatp\_connector\_id) | The ID of the Microsoft Defender Advanced Threat Protection Data Connector |
| <a name="output_mti_connector_id"></a> [mti\_connector\_id](#output\_mti\_connector\_id) | The ID of the Microsoft Threat Intelligence Data Connector |
| <a name="output_mtp_connector_id"></a> [mtp\_connector\_id](#output\_mtp\_connector\_id) | The ID of the Microsoft Threat Protection Data Connector |
| <a name="output_name"></a> [name](#output\_name) | Name of the Log Analytics workspace Sentinel is onboarded to. |
| <a name="output_office365_connector_id"></a> [office365\_connector\_id](#output\_office365\_connector\_id) | The ID of the Office 365 Data Connector |
| <a name="output_office365_project_connector_id"></a> [office365\_project\_connector\_id](#output\_office365\_project\_connector\_id) | The ID of the Office 365 Project Data Connector |
| <a name="output_office_atp_connector_id"></a> [office\_atp\_connector\_id](#output\_office\_atp\_connector\_id) | The ID of the Office ATP Data Connector |
| <a name="output_office_irm_connector_id"></a> [office\_irm\_connector\_id](#output\_office\_irm\_connector\_id) | The ID of the Office IRM Data Connector |
| <a name="output_office_powerbi_connector_id"></a> [office\_powerbi\_connector\_id](#output\_office\_powerbi\_connector\_id) | The ID of the Office Power BI Data Connector |
| <a name="output_resource"></a> [resource](#output\_resource) | The azurerm\_sentinel\_log\_analytics\_workspace\_onboarding resource (holds no secrets). |
| <a name="output_resource_id"></a> [resource\_id](#output\_resource\_id) | Resource ID of the Sentinel onboarding state on the Log Analytics workspace. |
| <a name="output_role_assignment_ids"></a> [role\_assignment\_ids](#output\_role\_assignment\_ids) | Map of role assignment IDs on the workspace, keyed like var.role\_assignments. |
| <a name="output_sentinel_alert_rule_fusion_id"></a> [sentinel\_alert\_rule\_fusion\_id](#output\_sentinel\_alert\_rule\_fusion\_id) | The ID of the Sentinel Fusion Alert Rule |
| <a name="output_sentinel_alert_rule_ml_behavior_analytics_id"></a> [sentinel\_alert\_rule\_ml\_behavior\_analytics\_id](#output\_sentinel\_alert\_rule\_ml\_behavior\_analytics\_id) | The ID of the Sentinel Machine Learning Behavior Analytics Alert Rule |
| <a name="output_sentinel_alert_rule_ms_security_incident_id"></a> [sentinel\_alert\_rule\_ms\_security\_incident\_id](#output\_sentinel\_alert\_rule\_ms\_security\_incident\_id) | The ID of the Sentinel MS Security Incident Alert Rule |
| <a name="output_sentinel_alert_rule_nrt_id"></a> [sentinel\_alert\_rule\_nrt\_id](#output\_sentinel\_alert\_rule\_nrt\_id) | The ID of the Sentinel NRT Alert Rule |
| <a name="output_sentinel_alert_rule_scheduled_id"></a> [sentinel\_alert\_rule\_scheduled\_id](#output\_sentinel\_alert\_rule\_scheduled\_id) | The ID of the Sentinel Scheduled Alert Rule |
| <a name="output_sentinel_alert_rule_threat_intelligence_id"></a> [sentinel\_alert\_rule\_threat\_intelligence\_id](#output\_sentinel\_alert\_rule\_threat\_intelligence\_id) | The ID of the Sentinel Threat Intelligence Alert Rule |
| <a name="output_sentinel_automation_rule_id"></a> [sentinel\_automation\_rule\_id](#output\_sentinel\_automation\_rule\_id) | The ID of the Sentinel Automation Rule |
| <a name="output_sentinel_workspace_id"></a> [sentinel\_workspace\_id](#output\_sentinel\_workspace\_id) | The ID of the Sentinel enabled Log Analytics Workspace |
| <a name="output_ti_connector_id"></a> [ti\_connector\_id](#output\_ti\_connector\_id) | The ID of the Threat Intelligence Data Connector |
| <a name="output_ti_taxii_connector_id"></a> [ti\_taxii\_connector\_id](#output\_ti\_taxii\_connector\_id) | The ID of the Threat Intelligence TAXII Data Connector |

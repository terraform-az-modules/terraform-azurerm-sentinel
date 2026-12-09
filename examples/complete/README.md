<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.10.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 4.43.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.6 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 4.43.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_log-analytics"></a> [log-analytics](#module\_log-analytics) | terraform-az-modules/log-analytics/azurerm | 2.1.1 |
| <a name="module_resource_group"></a> [resource\_group](#module\_resource\_group) | terraform-az-modules/resource-group/azurerm | 1.0.4 |
| <a name="module_sentinel"></a> [sentinel](#module\_sentinel) | ../../ | n/a |

## Resources

| Name | Type |
|------|------|
| [azurerm_client_config.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/client_config) | data source |

## Inputs

No inputs.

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
| <a name="output_name"></a> [name](#output\_name) | Name of the Log Analytics workspace Sentinel is onboarded to |
| <a name="output_office365_connector_id"></a> [office365\_connector\_id](#output\_office365\_connector\_id) | The ID of the Office 365 Data Connector |
| <a name="output_office365_project_connector_id"></a> [office365\_project\_connector\_id](#output\_office365\_project\_connector\_id) | The ID of the Office 365 Project Data Connector |
| <a name="output_office_atp_connector_id"></a> [office\_atp\_connector\_id](#output\_office\_atp\_connector\_id) | The ID of the Office ATP Data Connector |
| <a name="output_office_irm_connector_id"></a> [office\_irm\_connector\_id](#output\_office\_irm\_connector\_id) | The ID of the Office IRM Data Connector |
| <a name="output_office_powerbi_connector_id"></a> [office\_powerbi\_connector\_id](#output\_office\_powerbi\_connector\_id) | The ID of the Office Power BI Data Connector |
| <a name="output_resource_id"></a> [resource\_id](#output\_resource\_id) | Resource ID of the Sentinel onboarding state |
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
<!-- END_TF_DOCS -->

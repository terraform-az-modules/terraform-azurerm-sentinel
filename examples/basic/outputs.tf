output "sentinel_workspace_id" {
  value       = module.sentinel.sentinel_workspace_id
  description = "The ID of the Sentinel enabled Log Analytics Workspace"
}

output "sentinel_alert_rule_scheduled_id" {
  value       = module.sentinel.sentinel_alert_rule_scheduled_id
  description = "The ID of the Sentinel Scheduled Alert Rule"
}

output "resource_id" {
  value       = module.sentinel.resource_id
  description = "Resource ID of the Sentinel onboarding state"
}

output "name" {
  value       = module.sentinel.name
  description = "Name of the Log Analytics workspace Sentinel is onboarded to"
}

output "sentinel_workspace_id" {
  value       = module.sentinel.sentinel_workspace_id
  description = "The ID of the Sentinel enabled Log Analytics Workspace"
}

output "sentinel_alert_rule_scheduled_id" {
  value       = module.sentinel.sentinel_alert_rule_scheduled_id
  description = "The ID of the Sentinel Scheduled Alert Rule"
}

output "accountaccess_entitlements_application_arn" {
  description = "Map of application_arn values across all accountaccess_entitlements, keyed the same as var.accountaccess_entitlements except keys with no application_arn are omitted"
  value       = { for k, v in aws_accountaccess_entitlement.accountaccess_entitlements : k => v.application_arn if v.application_arn != null && length(v.application_arn) > 0 }
}
output "accountaccess_entitlements_entitlement" {
  description = "Map of entitlement values across all accountaccess_entitlements, keyed the same as var.accountaccess_entitlements except keys with no entitlement are omitted"
  value       = { for k, v in aws_accountaccess_entitlement.accountaccess_entitlements : k => v.entitlement if v.entitlement != null && length(v.entitlement) > 0 }
}
output "accountaccess_entitlements_entitlement_id" {
  description = "Map of entitlement_id values across all accountaccess_entitlements, keyed the same as var.accountaccess_entitlements except keys with no entitlement_id are omitted"
  value       = { for k, v in aws_accountaccess_entitlement.accountaccess_entitlements : k => v.entitlement_id if v.entitlement_id != null && length(v.entitlement_id) > 0 }
}
output "accountaccess_entitlements_region" {
  description = "Map of region values across all accountaccess_entitlements, keyed the same as var.accountaccess_entitlements except keys with no region are omitted"
  value       = { for k, v in aws_accountaccess_entitlement.accountaccess_entitlements : k => v.region if v.region != null && length(v.region) > 0 }
}


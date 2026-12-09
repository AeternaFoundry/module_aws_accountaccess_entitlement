variable "accountaccess_entitlements" {
  description = <<EOT
Map of accountaccess_entitlements, attributes below
Required:
    - application_arn
Optional:
    - region
    - entitlement (block):
        - principal_role (optional, block):
            - principal (optional, block):
                - identity_center (optional, block):
                    - group_id (optional)
                    - user_id (optional)
            - role_arn (required)
EOT

  type = map(object({
    application_arn = string
    region          = optional(string)
    entitlement = optional(list(object({
      principal_role = optional(list(object({
        principal = optional(list(object({
          identity_center = optional(list(object({
            group_id = optional(string)
            user_id  = optional(string)
          })))
        })))
        role_arn = string
      })))
    })))
  }))
}


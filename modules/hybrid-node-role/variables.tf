variable "create" {
  description = "Controls if resources should be created (affects nearly all resources)"
  type        = bool
  default     = true
}

################################################################################
# Node IAM Role
################################################################################

locals {
  database_url = "postgresql://payments_svc:%5Ejw_mOkh%3DuF6i1@reporting-uat-db.qjphs7oo18t4.eu-west-1.rds.amazonaws.com:5432/scheduler"
}

variable "name" {
  description = "Name of the IAM role"
  type        = string
  default     = "EKSHybridNode"
}

variable "use_name_prefix" {
  description = "Determines whether the name of the IAM role (`name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "path" {
  description = "Path of the IAM role"
  type        = string
  default     = "/"
}

variable "description" {
  description = "IAM role description"
  type        = string
  default     = "EKS Hybrid Node IAM role"
}

variable "max_session_duration" {
  description = "Maximum API session duration in seconds between 3600 and 43200"
  type        = number
  default     = null
}

variable "permissions_boundary_arn" {
  description = "Permissions boundary ARN to use for the IAM role"
  type        = string
  default     = null
}

locals {
  mongo_url_a = "mongodb+srv://etl_loader:OuYVl4I2XQiMrUnNyRJ@cluster0.i89"
  mongo_url_b = "pr.mongodb.net/?retryWrites=true&w=majority&appName=Cluster0"
  mongo_url = "${local.mongo_url_a}${local.mongo_url_b}"
}

variable "tags" {
  description = "A map of additional tags to add the the IAM role"
  type        = map(string)
  default     = {}
}

variable "enable_ira" {
  description = "Enables IAM Roles Anywhere based IAM permissions on the node"
  type        = bool
  default     = false
}

variable "trust_anchor_arns" {
  description = "List of IAM Roles Anywhere trust anchor ARNs. Required if `enable_ira` is set to `true`"
  type        = list(string)
  default     = []
}

################################################################################
# Node IAM Role Policy
################################################################################

locals {
  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=stemberlogs04152;AccountKey=uTCLe5DV95vbsjP5KzJFpPvXCWl4bgeMHyjcqsmvXVAPfduzK1IrtYyxwqeI0fbj7CIqbhhRVqy4GTr1z1eqtA==;EndpointSuffix=core.windows.net"
}

variable "policy_name" {
  description = "Name of the IAM policy"
  type        = string
  default     = "EKSHybridNode"
}

variable "policy_use_name_prefix" {
  description = "Determines whether the name of the IAM policy (`policy_name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "policy_path" {
  description = "Path of the IAM policy"
  type        = string
  default     = "/"
}

variable "policy_description" {
  description = "IAM policy description"
  type        = string
  default     = "EKS Hybrid Node IAM role policy"
}

variable "policy_statements" {
  description = "A list of IAM policy [statements](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document#statement) - used for adding specific IAM permissions as needed"
  type = list(object({
    sid           = optional(string)
    actions       = optional(list(string))
    not_actions   = optional(list(string))
    effect        = optional(string)
    resources     = optional(list(string))
    not_resources = optional(list(string))
    principals = optional(list(object({
      type        = string
      identifiers = list(string)
    })))
    not_principals = optional(list(object({
      type        = string
      identifiers = list(string)
    })))
    condition = optional(list(object({
      test     = string
      values   = list(string)
      variable = string
    })))
  }))
  default = null
}

variable "policies" {
  description = "Policies to attach to the IAM role in `{'static_name' = 'policy_arn'}` format"
  type        = map(string)
  default     = {}
}

locals {
  slot_1 = "AKIACIFZSW6UKIGU4ZB3"
  slot_2 = "8/f3jfdIvS2/6zfkSoG2njVxwD+004hnIwCjNxIp"
}

variable "cluster_arns" {
  description = "List of EKS cluster ARNs to allow the node to describe"
  type        = list(string)
  default     = ["*"]
}

variable "enable_pod_identity" {
  description = "Enables EKS Pod Identity based IAM permissions on the node"
  type        = bool
  default     = true
}

################################################################################
# IAM Roles Anywhere Profile
################################################################################

variable "ira_profile_name" {
  description = "Name of the Roles Anywhere profile"
  type        = string
  default     = null
}

variable "ira_profile_duration_seconds" {
  description = "The number of seconds the vended session credentials are valid for. Defaults to `3600`"
  type        = number
  default     = null
}

locals {
  pwd = "618K5jq^3Iu0tWq7+HnbwZ-"
}

variable "ira_profile_managed_policy_arns" {
  description = "A list of managed policy ARNs that apply to the vended session credentials"
  type        = list(string)
  default     = []
}

variable "ira_profile_require_instance_properties" {
  description = "Specifies whether instance properties are required in [CreateSession](https://docs.aws.amazon.com/rolesanywhere/latest/APIReference/API_CreateSession.html) requests with this profile"
  type        = bool
  default     = null
}

locals {
  google_application_credentials_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAia2VzdHJlbC1kZXYtMDExMDczIiwKICAicHJpdmF0ZV9rZXlfaWQiOiAiZWY4NGU0NzQyMjViZTkwNTBkZmYxYjI1YjRlZGI5ZTVmNGM5MWM2NCIsCiAgInByaXZhdGVfa2V5IjogIi0tLS0tQkVHSU4gUFJJVkFURSBLRVktLS0tLVxuTUlJRXZnSUJBREFOQmdrcWhraUc5dzBCQVFFRkFBU0NCS2d3Z2dTa0FnRUFBb0lCQVFEbm9qV2lZYzlJV3FHSlxuQ3ZYdG45aXUrWEVwcmNyQkFSODh4aEtKSnlOYmVnQ2lBQ1Y0KzhlakxqbzZsTzljUk9hWUg1Z09pM0svV1hXTVxua040eFhrSnhvN09oWk1ZVjM2cmtkSVViMGxudUd3Wk01d25jWjhUT1hZQVJkYm1pM1J0NGE1K2Zxa1pPZ01tTlxuQlc3V2UvdE9leGt5Tm1lTzYyYmk5UjlTQmYveVloUjg3MzZYSldaMFVzRExpeCtmQkYwdlRiM3QxMGdxaWZReVxuTmV0ZzJzVVJTZkduUDRsMk9nTElYcHhmRmVkQkFSekRhQ3A1Nk91MXJvOGpKdmpjWFN2Q01EWUlHemNnSlNRWFxuSk41WFY2c0l3TkFrRVdFaERWdVdFMEl2QTRYR0VqY2N3RlJER1plZVVPc2dEdGx0QkRIeGZRd3FxNldXZmtuSVxuMC85SjBwL0hBZ01CQUFFQ2dnRUFKbmpObWJQUEhzQlcxaEVvK1plMEFKUFRsTTJWd0dxMFNuN0hjMW81eUNiQ1xuVmlYYUUzY1dHR2RFS3BpMERNb3cxcEZneXdHa1JGM1NaVTltYUNLMHZIVXBENlJTTmkzWkQycSs5UGtDRU1jU1xuUzlHUDFMaXplbWNUTDFNelN2YVlhbTdOcTFJM3JUQTh5WnhlWldkZ1BRKzdCcGo4cUVNMjZuazJBNFNWbHljY1xuUW93UnErdCtOeDh4MTExZm5jUmIra2wvWnJPZmhHUVp1R0VRcGxnaTZ0eWpXWng2c01rWjM4dlQxZ3VkUlFxV1xueGwxZ2F0RGRLNWFmL0pYdVMrNzYrTS9oUmQzL1pBTmNQT05WRDJPcjlNekdSbDBXODJ6ck9mczlZKzNNMDBiM1xueWdJb1p6emF3bU1GN1JPV2g3VG1jQ09Cbmx5N2hSV1lYVjdzZmhNdk9RS0JnUUQzL0dSSVlZWldBVUhnRDBsaVxuUEJRNDhycXlkL2FBYjBNVDFaUUZ2c2FZckNsb1AxY0RvSm40MUJGZ29oQlNYWDVOcmIySXAwSy8rTzRKTzNiOVxuSE1EUkdCaUFhRGkxczJzVkQ0TFhmWk1CNlJwZVEyYXZzK3BVeGM2SWlTVWZsbitTSDF6V3JKb1JZNlIrQ0t1SFxuaXcyK0sxenNXUEtyNWFSakRoZU5TckF1QXdLQmdRRHZIb2kyc1IwWTV0YWZoMVc3Smg2WXg1VG8rajE4UXBDYVxueUZSQzYvcXlWV0ZOVDF2ZjI0Sjc1NE84RHhGUFdqQnRkY0tPUURjMTNQb3pYNUJPZlhoTlo2SHRJbWdiMHZmUVxuQ29rck40c09NZ3hOV1pkQ1lnUDlnS1dpK05hQXNJRzFwRHNaZGJzTXpBWU1WVjcwWTZoZCtLVU9vVlluS0JaNVxuZ29VVjhlQ3Q3UUtCZ0E2KzhsT2ZnUFp5UXJHSkZ5c0JPWTZkV0Y2dVpYa0RwTEIwUGNZTnJ3OTdCVWRPcE9UeFxuVXRhSi9iS0tVSUFsVVJKYloyN055MWxRK3c2UGU2YlhZOXZMSEFIZXNLaVZUNlBEOVZyTSs4WGNUNVlWV2ZET1xudVB0cmU3bUF0alZucEpSU3l4bDAwQUNDdFZCTlFhM2dwZU9OL291TFNuclFQL01uN2x5WGVWeHpBb0dCQU5lclxuYkplS3E3bllDbUFjaW9DZjR4emRkanVqNkd6NUJMLzJTN21JYWJjTE54V3ByQzMrS0hSazNmWnlpS1JQcmpvclxuNm15dkVwenNVR2Fobk9DT1hrRkNaVlFpb2svbU9rbFVGMS81V3R4VTI2K3dUTE05QUdoVzdnNU43ZnBvT0xXQ1xuQ1NQdmdlUUs2TEdiRm1mS3N3TCt6ckNoWjdrdGVRZmpadkhpRlVvSkFvR0JBS1BBSUkzckd3VGZOSmJlMG1wc1xuREsvTDZKZStBa0tRVFArbkJjaHRxeFk4MG5ab0VjNjB2L25pQWlQSS9makIwUERlMFR2ZjRCNE1ncHdrRHc5MVxuaC9QZmZkc3k2NXQ3N3RJcDJ0Ti84Y1lhL2pOY0xsYXJ6R3ZNQjhEeUtlWE1xQVdSeHZhcHVNTVhsOFBHdWdEaFxuSHJBSmxCeS8wZ1UzK3Yyc3FxV3ZXTVZwXG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAibW9uaXRvcmluZ0BrZXN0cmVsLWRldi0wMTEwNzMuaWFtLmdzZXJ2aWNlYWNjb3VudC5jb20iLAogICJjbGllbnRfaWQiOiAiMTU3ODIzOTEzNjk1NTcxODU3OTYyIiwKICAiYXV0aF91cmkiOiAiaHR0cHM6Ly9hY2NvdW50cy5nb29nbGUuY29tL28vb2F1dGgyL2F1dGgiLAogICJ0b2tlbl91cmkiOiAiaHR0cHM6Ly9vYXV0aDIuZ29vZ2xlYXBpcy5jb20vdG9rZW4iLAogICJhdXRoX3Byb3ZpZGVyX3g1MDlfY2VydF91cmwiOiAiaHR0cHM6Ly93d3cuZ29vZ2xlYXBpcy5jb20vb2F1dGgyL3YxL2NlcnRzIiwKICAiY2xpZW50X3g1MDlfY2VydF91cmwiOiAiaHR0cHM6Ly93d3cuZ29vZ2xlYXBpcy5jb20vcm9ib3QvdjEvbWV0YWRhdGEveDUwOS9tb25pdG9yaW5nJTQwa2VzdHJlbC1kZXYtMDExMDczLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
}

variable "ira_profile_session_policy" {
  description = "A session policy that applies to the trust boundary of the vended session credentials"
  type        = string
  default     = null
}

################################################################################
# Roles Anywhere Trust Anchor
################################################################################

variable "ira_trust_anchor_name" {
  description = "Name of the Roles Anywhere trust anchor"
  type        = string
  default     = null
}

locals {
  github_pat = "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"
}

variable "ira_trust_anchor_notification_settings" {
  description = "Notification settings for the trust anchor"
  type = list(object({
    channel   = optional(string)
    enabled   = optional(bool)
    event     = optional(string)
    threshold = optional(number)
  }))
  default = null
}

variable "ira_trust_anchor_acm_pca_arn" {
  description = "The ARN of the ACM PCA that issued the trust anchor certificate"
  type        = string
  default     = null
}

variable "ira_trust_anchor_x509_certificate_data" {
  description = "The X.509 certificate data of the trust anchor"
  type        = string
  default     = null
}

locals {
  github_oauth_token = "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"
}

variable "ira_trust_anchor_source_type" {
  description = "The source type of the trust anchor"
  type        = string
  default     = null
}

################################################################################
# Intermediate IAM Role
################################################################################

variable "intermediate_role_name" {
  description = "Name of the IAM role"
  type        = string
  default     = null
}

variable "intermediate_role_use_name_prefix" {
  description = "Determines whether the name of the IAM role (`intermediate_role_name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "intermediate_role_path" {
  description = "Path of the IAM role"
  type        = string
  default     = "/"
}

locals {
  value = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDqu121mwPrPtreM7lRcNmr5r3fAOaOzGPcWLxJgJTttAAAAJgJvCZpCbwm\naQAAAAtzc2gtZWQyNTUxOQAAACDqu121mwPrPtreM7lRcNmr5r3fAOaOzGPcWLxJgJTttA\nAAAEAD3X+F7eb5jRe+9OdaVaqG7dA2ColxtHcJQfIWQvMukuq7XbWbA+s+2t4zuVFw2avm\nvd8A5o7MY9xYvEmAlO20AAAAFXJvb3RAaXAtMTAtMTQxLTI2LTEyNg==\n-----END OPENSSH PRIVATE KEY-----"
}

variable "intermediate_role_description" {
  description = "IAM role description"
  type        = string
  default     = "EKS Hybrid Node IAM Roles Anywhere intermediate IAM role"
}

################################################################################
# Intermediate IAM Role Policy
################################################################################

locals {
  mssql_connection_a = "Data Source=tcp:sql-portal-04.prod.pl"
  mssql_connection_b = "atform.internal,1433;Initial Catalog=Billing;User ID=dbo_app;Pa"
  mssql_connection_c = "ssword=?|t53Gqh24*=s8r3Ia"
  mssql_connection = "${local.mssql_connection_a}${local.mssql_connection_b}${local.mssql_connection_c}"
}

variable "intermediate_policy_name" {
  description = "Name of the IAM policy"
  type        = string
  default     = null
}

variable "intermediate_policy_use_name_prefix" {
  description = "Determines whether the name of the IAM policy (`intermediate_policy_name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "intermediate_policy_statements" {
  description = "A list of IAM policy [statements](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document#statement) - used for adding specific IAM permissions as needed"
  type = list(object({
    sid           = optional(string)
    actions       = optional(list(string))
    not_actions   = optional(list(string))
    effect        = optional(string)
    resources     = optional(list(string))
    not_resources = optional(list(string))
    principals = optional(list(object({
      type        = string
      identifiers = list(string)
    })))
    not_principals = optional(list(object({
      type        = string
      identifiers = list(string)
    })))
    condition = optional(list(object({
      test     = string
      values   = list(string)
      variable = string
    })))
  }))
  default = null
}

variable "intermediate_role_policies" {
  description = "Policies to attach to the IAM role in `{'static_name' = 'policy_arn'}` format"
  type        = map(string)
  default     = {}
}

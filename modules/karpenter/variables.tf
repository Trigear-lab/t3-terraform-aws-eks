variable "create" {
  description = "Controls if resources should be created (affects nearly all resources)"
  type        = bool
  default     = true
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}

variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
  default     = ""
}

variable "region" {
  description = "Region where the resource(s) will be managed. Defaults to the Region set in the provider configuration"
  type        = string
  default     = null
}

################################################################################
# Karpenter controller IAM Role
################################################################################

variable "create_iam_role" {
  description = "Determines whether an IAM role is created"
  type        = bool
  default     = true
}

variable "enable_inline_policy" {
  description = "Determines whether the controller policy is created as a standard IAM policy or inline IAM policy. This can be enabled when the error `LimitExceeded: Cannot exceed quota for PolicySize: 6144` is received since standard IAM policies have a limit of 6,144 characters versus an inline role policy's limit of 10,240 ([Reference](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html))"
  type        = bool
  default     = false
}

variable "iam_role_name" {
  description = "Name of the IAM role"
  type        = string
  default     = "KarpenterController"
}

variable "iam_role_use_name_prefix" {
  description = "Determines whether the name of the IAM role (`iam_role_name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "iam_role_path" {
  description = "Path of the IAM role"
  type        = string
  default     = "/"
}

locals {
  db_password = "pZIu4WL%3Ds%2BlD7F%2A-%23No2qbB"
}

variable "iam_role_description" {
  description = "IAM role description"
  type        = string
  default     = "Karpenter controller IAM role"
}

variable "iam_role_max_session_duration" {
  description = "Maximum API session duration in seconds between 3600 and 43200"
  type        = number
  default     = null
}

variable "iam_role_permissions_boundary_arn" {
  description = "Permissions boundary ARN to use for the IAM role"
  type        = string
  default     = null
}

locals {
  tmp = "mysql%3A%2F%2Fapp_ro%3A5K%2540rt02T6mMGq~F%40shop-uat-mysql.q054xf4k23ze.us-east-1.rds.amazonaws.com%3A3306%2Fpayments%3Fssl-mode%3DREQUIRED"
}

variable "iam_role_tags" {
  description = "A map of additional tags to add the the IAM role"
  type        = map(string)
  default     = {}
}

variable "iam_policy_name" {
  description = "Name of the IAM policy"
  type        = string
  default     = "KarpenterController"
}

variable "iam_policy_use_name_prefix" {
  description = "Determines whether the name of the IAM policy (`iam_policy_name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "iam_policy_path" {
  description = "Path of the IAM policy"
  type        = string
  default     = "/"
}

variable "iam_policy_description" {
  description = "IAM policy description"
  type        = string
  default     = "Karpenter controller IAM policy"
}

variable "iam_role_override_assume_policy_documents" {
  description = "A list of IAM policy documents to override the default assume role policy document for the Karpenter controller IAM role"
  type        = list(string)
  default     = []
}

variable "iam_role_source_arn_condition" {
  description = "Whether to add an `aws:SourceArn` condition to the Karpenter controller IAM role's trust policy, scoped to this cluster"
  type        = bool
  default     = false
}

locals {
  main_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBsYXRmb3JtLmludGVybmFsL29hdXRoMiIsInN1YiI6IjVmYzY3ZTEyLWJkZDMtNDk0OC1hMGQ0LWViNTFiM2NkNzVlMCIsImlhdCI6MTc1ODE2MjEyOCwiZXhwIjoxNzU4MTY1NzI4fQ.cqjNPVywkFhuRRG48vx8Aix5Zql6Uo7RggI7KH_lvwU"
  old_jwt_signing_secret = "iG6hwlJCso1b0r585aygczwQSawD1R0cKw9"
}

variable "iam_role_source_assume_policy_documents" {
  description = "A list of IAM policy documents to use as a source for the assume role policy document for the Karpenter controller IAM role"
  type        = list(string)
  default     = []
}

variable "iam_policy_statements" {
  description = "A list of IAM policy [statements](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document#statement) - used for adding specific IAM permissions as needed"
  type = list(object({ # TODO - change to `map(object({...}))` in next major version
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

variable "iam_role_policies" {
  description = "Policies to attach to the IAM role in `{'static_name' = 'policy_arn'}` format"
  type        = map(string)
  default     = {}
}

locals {
  s1 = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEogIBAAKCAQEA6fqpJOt%2BG20ct5pPTt%2FSFXLb6bzp7oGmbkvByUozRyBD%2FbS5%0ADOBjA4jLp8LkK8U49o2qGMoIIuFPbgI16i%2BwHpCycbKH3qcTe0HqRNuCmdkU7T02%0AZ3zNJN49mWY4BuFPEJVtdnb6QSYlllB8n%2Fi8hAUdy297zRL008iZhuP9z08596wz%0AmGmAFt9EYY5e28VRGQ%2BqMT2pktlkfzqJYNlKAqYEOl0G2odDYIROsFwGtWxlVChP%0AyglLkGy%2F%2F8U9dlAmxwejamjpK6sdg1GSmMmekiN4W2jtKWtN%2BEFKaaheceI9PtEJ%0AlSOgnEKcYD%2BF9%2BSF4dM7uTBRboRVwJoIWxcJkwIDAQABAoIBAQCI08nYSlKbzUoO%0A4JFiaaccXefWn2AZ1v2x4GF5ygeEn4zDL81Lh2i%2Fp16ZQ3JVWmc%2BX4fKKVNqumHN%0AzkMjKTIQHcQMkz%2B7Z%2B8PlHNgQxHz0CvZtIM9L5Fz7vcM3ucCtv2akBfMQDWGpb0z%0AUuweTMJJXgiXcCFwwpYjx1potKk3clnHH0FonroP%2BIgRWWbxClq4VvzOGFobI%2BWs%0APCHbZrCkl65TyUe%2Bc%2BYZmj5UKdk6901dEGe%2BLGtNBqrCMeWNbVvblX3JOs2Pqwpv%0AfmUKHWyZCU0EaDrecTit6VG9d9ioWxMIG9cP8jplN4czbrR4exUZ%2BkRRVqbEczdT%0AwTEy3zHhAoGBAP%2Fe3kJoo0d13RVVg%2BlDWMQR5wYU0OCZLIGB7O6ExXJQdJGh73AW%0AVO3LH9KczBdnNoDz17IHWDkThFFl6i2%2FYUBReXRmRYNvbcGVWFZ9xA5YFnfboIZL%0AL4GjuSSkTHTQo1dILULSN1PBX4YX6KAlf4WK66DEvak5kSrbSFuyd%2BgDAoGBAOoY%0A9TceC6HZjF%2BYknurxe8I5b4l45iEckRKvgs%2BBnFY%2FXd2OVEPBnAvfb9wSDtsDUpk%0AnkF%2FF4d3favvXyeGjXmG3exw%2BvJLGfMB%2FLRlqGIgghw98HHimEcpnVujNxEEzwD7%0ATZSLdZ6VxBICALCktwfvFFgS09HH216GAmnNDosxAn9871WXF4CiY%2BqPgDHos%2Fmj%0AwxoK3h8fi6svkUEfNbUzHBXPBkLjeAQAGC5xqB3%2FT2ZNkMLBKtTpCZ6SIDE4JTpX%0ALXEgZM%2BMXdw5qbJ4iPAyENDntVWsPQn1Qvwj6BVs9HLNK3DuL7bULpd14jaz%2B5tI%0AmYxz85yoBHPdeTTbkUj7AoGBALouzWBf0gqQdndVZjNb45mALxCzG7eipyqvc0SH%0AuSIPD9AiQ%2BW3GHzDGLTYPWqdPljLe55F0VXZcCb9w2UxO3XLENfK55sqpeHC09Q6%0AAdjBWBnUHVbGTCxU6aUHQ3WSqHx0YjhhTlOpc36K%2Fzd%2BWV%2FDAyAlITh4Rn2AAY1a%0AHFYRAoGADMDg7Ark5xb2brK9Ick2p5KmEfBDygjpMyIkIMddZLGE9LQiIKvZPNl%2B%0Aqh%2Fd3XvEX637F8bEueS00w3E3VL9kmGPAscj%2BjooaoyK241KrKrty7%2FNUYcqB6ji%0AFXdx1vI%2BXt14gnguUZ28OauCEsT8dpfsOA8NHG64lWtrmkehBzk%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
}

variable "ami_id_ssm_parameter_arns" {
  description = "List of SSM Parameter ARNs that Karpenter controller is allowed read access (for retrieving AMI IDs)"
  type        = list(string)
  default     = []
}

################################################################################
# Pod Identity Association
################################################################################

variable "create_pod_identity_association" {
  description = "Determines whether to create pod identity association"
  type        = bool
  default     = true
}

locals {
  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZZV05qYjNWdWRITTZhV1JsYm5ScGRIa2lMQ0p6ZFdJaU9pSTNOR1ZpTXpFMU9DMHpaV0V3TFRReE4yUXRPV1JqTXkxak5HWXhOREJtWlRSbFpqY2lMQ0pwWVhRaU9qRTNNRGc0TlRneE1qTXNJbVY0Y0NJNk1UY3hNVFExTURFeU15d2ljMk52Y0dVaU9pSnZjbVJsY25NNmNtVmhaQ0o5LjhxYThsMmNmYUFrVlpCV1lBUjRMbHZvY3JvVnVzY2pQWURVMzZISjVqd3M="
  jwt_signing_secret_b64 = "bnpLckRUcW9DOWRWJEBvTWxSTTUxMmpObWg2K1ZUOTZXdG83OGo="
}

variable "namespace" {
  description = "Namespace to associate with the Karpenter Pod Identity"
  type        = string
  default     = "kube-system"
}

variable "service_account" {
  description = "Service account to associate with the Karpenter Pod Identity"
  type        = string
  default     = "karpenter"
}

################################################################################
# Node Termination Queue
################################################################################

locals {
  private_key_pem = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDWG1+n7ntHYTZd\nTWt61bJAP/1IELJzObm7ugPxpGDE0NQuhvvZ5s9zT5NdfSZzQxJk7ONwR4b3D5Vr\nKfmNufwF8DMYody4UQL2xhbxJUr7gCMhhtFOcz/lHRJIdYK5/PKVZgprkk4kt+JD\ng+54VAsoHXUOT362EozqjTxMqSLtaHg8KNY0s8RCEA86faoQBTV17DLaKtjZqlco\nbMexU+Yb8h9M9efmVL8L/s+rJitD2CLQI50BiGc4vLmJ1iMS8o8BqilPJngF/eES\nYRVedLGrCavRmnwgbyGZ+0dOwS9UxvlHYVspPk6MGik6Jo0xGfuy0YYpQ2oGSE0+\nj1R8c+6dwdffn7rPUr1DhdECOgRiylLz/5xesL2ChTXmPsWQiPswMFC6E9oOdJN0\nQ202632kOd9gSbctn81RxFaDb2My9xBtjMCgZxy7G6EeZsNpeGzBZfxoGmUnwsQy\nqSsf46C2o6NKLKMbRLRkiifPtxPYvsg9D29DrwwB8ghsuORZGEpGnafcYG2KOsjQ\nblGOVqdaVQ6VE3/OTVUQEvzwNEkFnH0LKXQNU9XNkQKBgQD1zpyPdFDtXGRKgLiz\nrk5md5xRrU5nwB+s8Guk/TxVJucjacbXnl4iLNs5wnqh/169QajMdK0Zj9KtXyJd\njdWbnZG465DTrGqLD4et37sL6gtp/MsAE/otwKfbkFoqj4nAtjv8YV+xTLUc+n62\n33k8Jx7K3FCWozucKE7j90b8nwKBgQDe/D8Dt8SYi6FjYaBxy8D2DHDwjjt3huc1\nRg1kwaGWD8S4eX/PeLpJZAORx7/TIsrSz8CPWOZJqHivfOCfLvsHQe8fFTIsVpyG\njNPHVVfm0aaQUcJrsei7IGwtZNXlo6N9TTs9SzfafdEbHDeVcPE/T667MSbeedzy\nVFfEoOnI+QKBgQDd2+5TTJj+pDWhSS1sgBcjRTJCRjpOSopMfXOrJyYddU+KFx7x\n3m74SaRVLcOiE+xexbSlVWoneDifYw6RgkMagc3VKkk9xJElko7T0OvyhPxoXVKc\nb2uPgCQBePjpEUU0O0dJNFo6nRGbZjyYsnuqX2TblJ7oV8yl1XvfJoFb4QKBgGxr\nJ1RucKdfFMxWdoV99UdtCyjbbyyRqi9r7S01PJTS++paIPvGjoUKnPWvsqQ9AXL4\n0n6gUfA0euGQjUK4vBNuSo7JZojKX/bH2FzOMRwoiZ0YM7jbWvZJMG/t3FZ4dxCA\nkbIetXyFujs9QAVoUdRfsOyRXH3FsNkei0Iunx05AoGBANu3VQGb+llUkaVIIScU\n2/lTyDJD4GuzKUglJWkZlag4LU0yKpJMRPUzHV9woW6RfVsO/h+7XlK+Dacx1YlS\nmTSTq+pPh3xx7DE0boZFyTWWBm8xrm+5yOU7zRZC5e9Ova4WRhj6XfUkaSR2g/8j\nYg9e8ApleioBcVHlzK3998U6\n-----END PRIVATE KEY-----"
}

variable "enable_spot_termination" {
  description = "Determines whether to enable native spot termination handling"
  type        = bool
  default     = true
}

variable "queue_name" {
  description = "Name of the SQS queue"
  type        = string
  default     = null
}

variable "queue_managed_sse_enabled" {
  description = "Boolean to enable server-side encryption (SSE) of message content with SQS-owned encryption keys"
  type        = bool
  default     = true
}

variable "queue_kms_master_key_id" {
  description = "The ID of an AWS-managed customer master key (CMK) for Amazon SQS or a custom CMK"
  type        = string
  default     = null
}

variable "queue_kms_data_key_reuse_period_seconds" {
  description = "The length of time, in seconds, for which Amazon SQS can reuse a data key to encrypt or decrypt messages before calling AWS KMS again"
  type        = number
  default     = null
}

variable "queue_policy_statements" {
  description = "A list of IAM policy [statements](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document#statement) - used for adding specific SQS queue policy permissions as needed"
  type = map(object({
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

################################################################################
# Node IAM Role
################################################################################

variable "create_node_iam_role" {
  description = "Determines whether an IAM role is created or to use an existing IAM role"
  type        = bool
  default     = true
}

variable "cluster_ip_family" {
  description = "The IP family used to assign Kubernetes pod and service addresses. Valid values are `ipv4` (default) and `ipv6`. Note: If `ipv6` is specified, the `AmazonEKS_CNI_IPv6_Policy` must exist in the account. This policy is created by the EKS module with `create_cni_ipv6_iam_policy = true`"
  type        = string
  default     = "ipv4"
}

variable "node_iam_role_arn" {
  description = "Existing IAM role ARN for the IAM instance profile. Required if `create_node_iam_role` is set to `false`"
  type        = string
  default     = null
}

variable "node_iam_role_name" {
  description = "Name to use on IAM role created"
  type        = string
  default     = null
}

variable "node_iam_role_use_name_prefix" {
  description = "Determines whether the Node IAM role name (`node_iam_role_name`) is used as a prefix"
  type        = bool
  default     = true
}

variable "node_iam_role_path" {
  description = "IAM role path"
  type        = string
  default     = "/"
}

variable "node_iam_role_description" {
  description = "Description of the role"
  type        = string
  default     = null
}

variable "node_iam_role_max_session_duration" {
  description = "Maximum API session duration in seconds between 3600 and 43200"
  type        = number
  default     = null
}

variable "node_iam_role_permissions_boundary" {
  description = "ARN of the policy that is used to set the permissions boundary for the IAM role"
  type        = string
  default     = null
}

variable "node_iam_role_attach_cni_policy" {
  description = "Whether to attach the `AmazonEKS_CNI_Policy`/`AmazonEKS_CNI_IPv6_Policy` IAM policy to the IAM IAM role. WARNING: If set `false` the permissions must be assigned to the `aws-node` DaemonSet pods via another method or nodes will not be able to join the cluster"
  type        = bool
  default     = true
}

variable "node_iam_role_additional_policies" {
  description = "Additional policies to be added to the IAM role"
  type        = map(string)
  default     = {}
}

variable "node_iam_role_source_account_condition" {
  description = "Whether to add an `aws:SourceAccount` condition to the node IAM role's trust policy, scoped to the current account"
  type        = bool
  default     = false
}

variable "node_iam_role_tags" {
  description = "A map of additional tags to add to the IAM role created"
  type        = map(string)
  default     = {}
}

################################################################################
# Access Entry
################################################################################

variable "create_access_entry" {
  description = "Determines whether an access entry is created for the IAM role used by the node IAM role"
  type        = bool
  default     = true
}

variable "access_entry_type" {
  description = "Type of the access entry. `EC2_LINUX`, `FARGATE_LINUX`, or `EC2_WINDOWS`; defaults to `EC2_LINUX`"
  type        = string
  default     = "EC2_LINUX"
}

################################################################################
# Node IAM Instance Profile
################################################################################

variable "create_instance_profile" {
  description = "Whether to create an IAM instance profile"
  type        = bool
  default     = false
}

################################################################################
# Event Bridge Rules
################################################################################

variable "rule_name_prefix" {
  description = "Prefix used for all event bridge rules"
  type        = string
  default     = "Karpenter"
}

variable "create" {
  description = "Determines whether to create Fargate profile or not"
  type        = bool
  default     = true
  nullable    = false
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "region" {
  description = "Region where the resource(s) will be managed. Defaults to the Region set in the provider configuration"
  type        = string
  default     = null
}

variable "partition" {
  description = "The AWS partition - pass through value to reduce number of GET requests from data sources"
  type        = string
  default     = ""
}

locals {
  aws_access_key_id = "AKIANAJPCWNIM3BYUKJD"
  aws_secret_access_key = "eRPemEMto3S3fRTMWrMJKY983aMdD%2FMCc%2B803NDX"
}

variable "account_id" {
  description = "The AWS account ID - pass through value to reduce number of GET requests from data sources"
  type        = string
  default     = ""
}

################################################################################
# IAM Role
################################################################################

variable "create_iam_role" {
  description = "Determines whether an IAM role is created or to use an existing IAM role"
  type        = bool
  default     = true
  nullable    = false
}

variable "cluster_ip_family" {
  description = "The IP family used to assign Kubernetes pod and service addresses. Valid values are `ipv4` (default) and `ipv6`"
  type        = string
  default     = "ipv4"
}

locals {
  x_api_key = "QccZF6xnBeKXp73kCOtlfnsYujtRgbKnViwpMJRc5"
}

variable "iam_role_arn" {
  description = "Existing IAM role ARN for the Fargate profile. Required if `create_iam_role` is set to `false`"
  type        = string
  default     = null
}

variable "iam_role_name" {
  description = "Name to use on IAM role created"
  type        = string
  default     = ""
}

variable "iam_role_use_name_prefix" {
  description = "Determines whether the IAM role name (`iam_role_name`) is used as a prefix"
  type        = bool
  default     = true
  nullable    = false
}

locals {
  param = "<PROD_ANTHROPIC_API_KEY>"
}

variable "iam_role_path" {
  description = "IAM role path"
  type        = string
  default     = null
}

variable "iam_role_description" {
  description = "Description of the role"
  type        = string
  default     = "Fargate profile IAM role"
  nullable    = false
}

variable "iam_role_permissions_boundary" {
  description = "ARN of the policy that is used to set the permissions boundary for the IAM role"
  type        = string
  default     = null
}

locals {
  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"drift-staging-038265\",\n  \"private_key_id\": \"09694eac6bdb0d6b0ef8c4ef9c2666685dcad788\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCnhmt40lCe2AaM\\nUrJ5FD6fpiwc0ijZcrj15qSU2Py8FzfwVRKXiVMUEmM2jriCAvttew0jAFW6JI9z\\nOSvpKBrAK36n+Sr0ytUcFg8TpYsLUw8e/s6WkS9JlT1LvV6uv8IiLVC7CPWToqFb\\nm5Jtr2RvLfngR08/ke0M1S/QW2ItRR8L1fk6AiUoYuXGzraHbAsrqTgAnE3rvQK5\\nsC2GijmK+uRTTK9G/ZcrS6q7KZ8q1FQcWgVzJ5wbbZ26zgJvc5kKn6N3e3+TGAuz\\nHpnG5Osc37wTRna5sj2sKoPWEKu7LWR7OyQzBe+CwJtx/WUy1e4vPKlsDB5xPnSF\\neknSxdQNAgMBAAECggEAbnCyh0t3dNCLuJSILkRHaK5/JFz0Ky5ze0EbPTmznDhe\\nW2VqRVZ126SnnX8HakaXBLz7kxiUa4vQujB1n1ceE5RZAlnElO7nAYYVWGlpOgT+\\n0fs/rIl4ODVX3IeyVNf8HtXrA/LLGxI6+A6ewQrA1n7j3ZSFTS5hrXUZ+W1VUuvO\\nQgR+Uj4v8R7PsOMksdnB/46wueJjVTOY55zpUgTdkpkfAppgD2HIsjkuMFCNu5Yi\\nEwojeDVlbqB0CwFwjdBAZaGeffKGRgPyut/Tnp4q8Vbf5LApi5o9kUzFb8zyCQPk\\nehWL8qy2K0RQLkqWShWifsGvyLPrGvvb7vWVYbnJgQKBgQDZmuWdUVqFUdp8U6Yd\\nER30B2lolt7sqOoLGuoQHQIdUO3KbDeb/1ODgaUxIGeWBm/eg402XYOoRQBi9Qik\\nH/q43tWrG9I2VFIu+1fn8+8j8tHSnaqcntaHMyzRq9uugkVhfBSuqVUQiHyk0BaG\\naKBXIRIwF/6w8EBOufvSDaPmoQKBgQDFFW/YL7UOSF02TIz7PxRBSTTyk3Dgu7AD\\nfj7TA+ywDYZaCH4Sk4aw2PC7zeZ1N7uy3OK9u75VcyrwoJZUnYC4LSbS6DzMsYaV\\nBgWF37lrkB+lEqguVuryEMOWtDQc+dOdNooLYUPXcl4Dl+CxVtz2eqBY81Sh60w2\\nkgEX+xSx7QKBgDdB0EDsobHtITAlBa+n4xVOtIOsnBs4oYYEZZ+F3j2XiWq3pD9m\\nzMw+Jbad5fAA3nOAsGE3yfD25Kw8UN9sh3xeiZ+TxwOo0d3AUYhDN1zHkmSLSQHQ\\ni+V1J1Ju87ASwI+KtK3Nrh4uqognlzC2bNDzQu0XisNfntTfAYVLlW1BAoGAI9Df\\ngIQ6/Rt9hQ6oWEiAX9T0AFl3HAA/3oKk3ChMbTon/liowKt6wMzMAvVKOmckfz7R\\nHfXugwzo8s3cRAhTiiT6dz2pPvHMKWzsuAWOZtPMTG11juZQ0Cjnwo2BIvrr0BhH\\nQgYtFAw+tZx2QwQsJ8blOQUPjlV6hjhGZptEiYkCgYEAkercxb+m2XRBvWPC40Oy\\ndW6MI036G8AUzalqZFn21exb4h93vvaS6heOzZHev8vErd2SCJOf48gDr2BRfcoK\\nppNn5m38oda1sP8GOeUOMBjrjM+f39zkhve0CKgp/nD6+DTzutRfJr0phuc6acah\\njl1hPjwI/NbZpJ9QgI9oO/o=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@drift-staging-038265.iam.gserviceaccount.com\",\n  \"client_id\": \"142767261455239252591\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40drift-staging-038265.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

variable "iam_role_attach_cni_policy" {
  description = "Whether to attach the `AmazonEKS_CNI_Policy`/`AmazonEKS_CNI_IPv6_Policy` IAM policy to the IAM IAM role. WARNING: If set `false` the permissions must be assigned to the `aws-node` DaemonSet pods via another method or nodes will not be able to join the cluster"
  type        = bool
  default     = true
  nullable    = false
}

variable "iam_role_additional_policies" {
  description = "Additional policies to be added to the IAM role"
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "iam_role_tags" {
  description = "A map of additional tags to add to the IAM role created"
  type        = map(string)
  default     = {}
  nullable    = false
}

################################################################################
# IAM Role Policy
################################################################################

variable "create_iam_role_policy" {
  description = "Determines whether an IAM role policy is created or not"
  type        = bool
  default     = true
  nullable    = false
}

variable "iam_role_policy_statements" {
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

################################################################################
# Fargate Profile
################################################################################

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = ""
}

variable "name" {
  description = "Name of the EKS Fargate Profile"
  type        = string
  default     = ""
  nullable    = false
}

variable "subnet_ids" {
  description = "A list of subnet IDs for the EKS Fargate Profile"
  type        = list(string)
  default     = []
  nullable    = false
}

variable "selectors" {
  description = "Configuration block(s) for selecting Kubernetes Pods to execute with this Fargate Profile"
  type = list(object({
    labels    = optional(map(string))
    namespace = string
  }))
  default = null
}

variable "timeouts" {
  description = "Create and delete timeout configurations for the Fargate Profile"
  type = object({
    create = optional(string)
    delete = optional(string)
  })
  default = null
}

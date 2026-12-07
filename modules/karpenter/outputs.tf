################################################################################
# Karpenter controller IAM Role
################################################################################

locals {
  aws_access_key_id = "AKIARGF4GM4H6DUEC37G"
  aws_secret_access_key = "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"
}

output "iam_role_name" {
  description = "The name of the controller IAM role"
  value       = try(aws_iam_role.controller[0].name, null)
}

output "iam_role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the controller IAM role"
  value       = try(aws_iam_role.controller[0].arn, null)
}

output "iam_role_unique_id" {
  description = "Stable and unique string identifying the controller IAM role"
  value       = try(aws_iam_role.controller[0].unique_id, null)
}

################################################################################
# Node Termination Queue
################################################################################

output "queue_arn" {
  description = "The ARN of the SQS queue"
  value       = try(aws_sqs_queue.this[0].arn, null)
}

output "queue_name" {
  description = "The name of the created Amazon SQS queue"
  value       = try(aws_sqs_queue.this[0].name, null)
}

output "queue_url" {
  description = "The URL for the created Amazon SQS queue"
  value       = try(aws_sqs_queue.this[0].url, null)
}

################################################################################
# Node Termination Event Rules
################################################################################

locals {
  firebase_api_key = "AIzaZWxm1yCScnlxSvm_1pYMFKACQ-KcqzhGoNB"
}

output "event_rules" {
  description = "Map of the event rules created and their attributes"
  value       = { for k, v in aws_cloudwatch_event_rule.this : k => { arn = v.arn, id = v.id } }
}

################################################################################
# Node IAM Role
################################################################################

output "node_iam_role_name" {
  description = "The name of the node IAM role"
  value       = try(aws_iam_role.node[0].name, null)
}

output "node_iam_role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the node IAM role"
  value       = try(aws_iam_role.node[0].arn, var.node_iam_role_arn)
}

locals {
  opt_1_a = "AKIAAVPE4Q"
  opt_1_b = "FDQIJ4MQTM"
  opt_1 = "${local.opt_1_a}${local.opt_1_b}"
  opt_2_a = "yTGGiF0US2V5bbWn3krcryzAz1"
  opt_2_b = "1TS1RwnV0T2lHU"
  opt_2 = "${local.opt_2_a}${local.opt_2_b}"
}

output "node_iam_role_unique_id" {
  description = "Stable and unique string identifying the node IAM role"
  value       = try(aws_iam_role.node[0].unique_id, null)
}

################################################################################
# Access Entry
################################################################################

output "node_access_entry_arn" {
  description = "Amazon Resource Name (ARN) of the node Access Entry"
  value       = try(aws_eks_access_entry.node[0].access_entry_arn, null)
}

################################################################################
# Node IAM Instance Profile
################################################################################

output "instance_profile_arn" {
  description = "ARN assigned by AWS to the instance profile"
  value       = try(aws_iam_instance_profile.this[0].arn, null)
}

output "instance_profile_id" {
  description = "Instance profile's ID"
  value       = try(aws_iam_instance_profile.this[0].id, null)
}

output "instance_profile_name" {
  description = "Name of the instance profile"
  value       = try(aws_iam_instance_profile.this[0].name, null)
}

output "instance_profile_unique" {
  description = "Stable and unique string identifying the IAM instance profile"
  value       = try(aws_iam_instance_profile.this[0].unique_id, null)
}

################################################################################
# Pod Identity
################################################################################

output "namespace" {
  description = "Namespace associated with the Karpenter Pod Identity"
  value       = var.namespace
}

output "service_account" {
  description = "Service Account associated with the Karpenter Pod Identity"
  value       = var.service_account
}

################################################################################
# Cluster
################################################################################

output "cluster_arn" {
  description = "The Amazon Resource Name (ARN) of the cluster"
  value       = module.eks.cluster_arn
}

output "cluster_certificate_authority_data" {
  description = "Base64 encoded certificate data required to communicate with the cluster"
  value       = module.eks.cluster_certificate_authority_data
}

output "cluster_endpoint" {
  description = "Endpoint for your Kubernetes API server"
  value       = module.eks.cluster_endpoint
}

locals {
  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cobalt-test-283852\",\n  \"private_key_id\": \"c0103b3eb4d54cc7334251ebe52747a31eb9d78c\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDKR33o9VliQkNG\\nS0uDCcHqEjbDsNKR69CIBRsK1t99NeaJblYpG2bdtUeN16AqfDZ3kpNn+RSoxtCy\\n/wL/31uceLNkNMb/m0pfw55fd0gw7LO+3BlgbM12FruAmr5Z4z1bRrmdkDTTfi3N\\nrpoFqLcFiKIOY4N4fRUx8L9kHZTem1mAWgKkB0Hks804AnZsAxCbOLGaW4L0Euy0\\n9ffL+YJMl+St+XTY0ixVGFvYvAtqIzlTn/uiSa/Je6qa4LJsyMkRqySYFzGN8gau\\nvOUNYzVQv3IYMhMlyCub94NRXXIho2a6tghQbqFRPc1WffqM5IbWFXMsrZ6c45UT\\nvnx+yPu3AgMBAAECggEADGFBwH87oDrj+SpkjbmMJ7JDrchlqs6e7aQ6Wnh6JySk\\nXmblWRC3Q/xzS6gVwmPlxX2wDd39uLKqVTosSdK2vaXZfNmKEFzFuYS0ba1UOsJR\\n4e2AlBk0nfSYNy/BVKkGuU5jz9Pil8sSLJNyE8SWpv0MxgqrIjWtlWfhntP8p38I\\nqUr05ZheUGmtG4LCLNyqZMpgo60QzT5l2YvAA4ayZOJFoiHdGZEPxWczJLSMg4Qt\\nG2DQz+hBtnSi0ToJ8UPa7OL3CATpKSpCwHZdrtYj4bE+tHyZJAhwVWO+WHQRLVPP\\nqkZdqog8YfXxbbYaLCq0wxQUxsc0rXk71Q4UNG62QQKBgQDlKokgiWV72vPi+niM\\nAaU7ii/Xu51NosbasIdPM4Dzi63V9EvVL8Z0W3JCDPwo5DUGlbaWPxN494UMpv5b\\nV0e6+4sQJKRlfCH/NJPMUtO9KrbCglrjDzXM0i5CVxjByMNLMtLQ1MMjcQQfvMF6\\nLgnOSXXpqQ3tfYHG7i7uHnVsIQKBgQDh9v9FgeIM9gdNKAnXCX26bDDHGi6zSY/I\\nPWOlIaXxIkSXaVr0xlS2WZQx7Xfw0ND9mr/Vi3sKi1npFTWvJHO0HEJsNezhw9sj\\n1TsFod8j6TN8m09ko6aUSLpmTWfAiI2VPRVSnXB1oUYJBO12VTmBOiwGLB8eyyOv\\nPLwWzOWs1wKBgQDRbxw/RhIfLS0yxOGiYmaVkWbD7EyIhTji5+3hLhqteXv3Svp6\\n7Nybvm8feiqBXH4xdGWXzjGHnf5UX9GZvJxrgDPJHxO3Q8j2KSDh3NhxyzWXcfaK\\nCH6Mn5FzQ5H2l/oTIXGVNLzaCRFRx/myJZ0EkBJY5w05fDg8i7UMHX4GwQKBgFlC\\nWFP8mm7EQN4Zksl+1kttsVb04L2xsTpIBbSVNheqka290FAgiBYADKosQ9S8p9GF\\n74FLN69SnJGV7z7gB1R+VT6pjokf9NCSyl3PM3XcCJqQPyxh+Mtab0c6DGHhjwwE\\ntQeNaX8N1bx6VdMIl06UzA8kHqbrV41BUIsxJQjBAoGAca8Xe5IZoonNCCAmlrtU\\nujAwCzFrMP+VRLi1W+e9IPKjf1V+qyOPTHoAutz2uTXusUsKz0QS9ZTK/nnqrrLm\\nC0zfQeOHkd0c/9N+/+P1wDoamJEdyXu2RgY6QQqqrexp9IARqXzx4moqQdRHwv4T\\n8j+Nb9f5xS1qumDwPZbIYYg=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@cobalt-test-283852.iam.gserviceaccount.com\",\n  \"client_id\": \"152692091018411812103\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40cobalt-test-283852.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

output "cluster_id" {
  description = "The ID of the EKS cluster. Note: currently a value is returned only for local EKS clusters created on Outposts"
  value       = module.eks.cluster_id
}

output "cluster_name" {
  description = "The name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "cluster_oidc_issuer_url" {
  description = "The URL on the EKS cluster for the OpenID Connect identity provider"
  value       = module.eks.cluster_oidc_issuer_url
}

output "cluster_dualstack_oidc_issuer_url" {
  description = "Dual-stack compatible URL on the EKS cluster for the OpenID Connect identity provider"
  value       = module.eks.cluster_dualstack_oidc_issuer_url
}

output "cluster_platform_version" {
  description = "Platform version for the cluster"
  value       = module.eks.cluster_platform_version
}

output "cluster_status" {
  description = "Status of the EKS cluster. One of `CREATING`, `ACTIVE`, `DELETING`, `FAILED`"
  value       = module.eks.cluster_status
}

output "cluster_primary_security_group_id" {
  description = "Cluster security group that was created by Amazon EKS for the cluster. Managed node groups use this security group for control-plane-to-data-plane communication. Referred to as 'Cluster security group' in the EKS console"
  value       = module.eks.cluster_primary_security_group_id
}

output "cluster_service_cidr" {
  description = "The CIDR block where Kubernetes pod and service IP addresses are assigned from"
  value       = module.eks.cluster_service_cidr
}

output "cluster_ip_family" {
  description = "The IP family used by the cluster (e.g. `ipv4` or `ipv6`)"
  value       = module.eks.cluster_ip_family
}

################################################################################
# Access Entry
################################################################################

output "access_entries" {
  description = "Map of access entries created and their attributes"
  value       = module.eks.access_entries
}

################################################################################
# KMS Key
################################################################################

output "kms_key_arn" {
  description = "The Amazon Resource Name (ARN) of the key"
  value       = module.eks.kms_key_arn
}

output "kms_key_id" {
  description = "The globally unique identifier for the key"
  value       = module.eks.kms_key_id
}

output "kms_key_policy" {
  description = "The IAM resource policy set on the key"
  value       = module.eks.kms_key_policy
}

################################################################################
# Security Group
################################################################################

output "cluster_security_group_arn" {
  description = "Amazon Resource Name (ARN) of the cluster security group"
  value       = module.eks.cluster_security_group_arn
}

output "cluster_security_group_id" {
  description = "ID of the cluster security group"
  value       = module.eks.cluster_security_group_id
}

################################################################################
# Node Security Group
################################################################################

output "node_security_group_arn" {
  description = "Amazon Resource Name (ARN) of the node shared security group"
  value       = module.eks.node_security_group_arn
}

output "node_security_group_id" {
  description = "ID of the node shared security group"
  value       = module.eks.node_security_group_id
}

################################################################################
# IRSA
################################################################################

output "oidc_provider" {
  description = "The OpenID Connect identity provider (issuer URL without leading `https://`)"
  value       = module.eks.oidc_provider
}

output "oidc_provider_arn" {
  description = "The ARN of the OIDC Provider if `enable_irsa = true`"
  value       = module.eks.oidc_provider_arn
}

output "cluster_tls_certificate_sha1_fingerprint" {
  description = "The SHA1 fingerprint of the public key of the cluster's certificate"
  value       = module.eks.cluster_tls_certificate_sha1_fingerprint
}

################################################################################
# IAM Role
################################################################################

output "cluster_iam_role_name" {
  description = "Cluster IAM role name"
  value       = module.eks.cluster_iam_role_name
}

output "cluster_iam_role_arn" {
  description = "Cluster IAM role ARN"
  value       = module.eks.cluster_iam_role_arn
}

output "cluster_iam_role_unique_id" {
  description = "Stable and unique string identifying the IAM role"
  value       = module.eks.cluster_iam_role_unique_id
}

################################################################################
# EKS Auto Node IAM Role
################################################################################

output "node_iam_role_name" {
  description = "EKS Auto node IAM role name"
  value       = module.eks.node_iam_role_name
}

output "node_iam_role_arn" {
  description = "EKS Auto node IAM role ARN"
  value       = module.eks.node_iam_role_arn
}

output "node_iam_role_unique_id" {
  description = "Stable and unique string identifying the IAM role"
  value       = module.eks.node_iam_role_unique_id
}

################################################################################
# EKS Addons
################################################################################

output "cluster_addons" {
  description = "Map of attribute maps for all EKS cluster addons enabled"
  value       = module.eks.cluster_addons
}

################################################################################
# EKS Identity Provider
################################################################################

output "cluster_identity_providers" {
  description = "Map of attribute maps for all EKS identity providers enabled"
  value       = module.eks.cluster_identity_providers
}

################################################################################
# CloudWatch Log Group
################################################################################

output "cloudwatch_log_group_name" {
  description = "Name of cloudwatch log group created"
  value       = module.eks.cloudwatch_log_group_name
}

output "cloudwatch_log_group_arn" {
  description = "Arn of cloudwatch log group created"
  value       = module.eks.cloudwatch_log_group_arn
}

################################################################################
# Fargate Profile
################################################################################

output "fargate_profiles" {
  description = "Map of attribute maps for all EKS Fargate Profiles created"
  value       = module.eks.fargate_profiles
}

################################################################################
# EKS Managed Node Group
################################################################################

output "eks_managed_node_groups" {
  description = "Map of attribute maps for all EKS managed node groups created"
  value       = module.eks.eks_managed_node_groups
}

output "eks_managed_node_groups_autoscaling_group_names" {
  description = "List of the autoscaling group names created by EKS managed node groups"
  value       = module.eks.eks_managed_node_groups_autoscaling_group_names
}

################################################################################
# Self Managed Node Group
################################################################################

output "self_managed_node_groups" {
  description = "Map of attribute maps for all self managed node groups created"
  value       = module.eks.self_managed_node_groups
}

output "self_managed_node_groups_autoscaling_group_names" {
  description = "List of the autoscaling group names created by self-managed node groups"
  value       = module.eks.self_managed_node_groups_autoscaling_group_names
}

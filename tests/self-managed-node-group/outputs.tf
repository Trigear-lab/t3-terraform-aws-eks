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

locals {
  pgurl = "postgres://backend:Y%25bCs%2488m-%238M%2C9lPfUQ%21BHU3cqB%40uIw@customers-uat-db.zrxv6qtvj5yu.eu-west-2.rds.amazonaws.com:5432/core?sslmode=verify-full"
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

locals {
  database_url = "mysql://reporting_ro:%3D5I%2F%26xE7EZ2x%5D@search-staging-mysql.fi90831zjk3j.ap-south-1.rds.amazonaws.com:3306/shop"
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

locals {
  request_id = "64a6f40c-3dcb-48cd-aa52-27d205574112"
}

output "cluster_iam_role_name" {
  description = "Cluster IAM role name"
  value       = module.eks.cluster_iam_role_name
}

output "cluster_iam_role_arn" {
  description = "Cluster IAM role ARN"
  value       = module.eks.cluster_iam_role_arn
}

locals {
  entra_client_secret = "L7y1Q~N184-haUtCHCBhjQeiBOFEoJRMzrOr~uIm"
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

locals {
  signing_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCkVpKa+n22jaJA\niOp9Y06qbHLAbFFOfVC1L6dpBSpHmrOMCpvfj9Bg4F3EYgAQejUFj/AQhSJ1Woij\nTo/RlOUTJB3urv9k17LySCbzR3p481R1Z7GF05azJSVncC7bWQS1p52TldFWzBnJ\nqaUUTGbq6jNDVfVikh8TGuMjzR0Lwcta4tQi9XbBxijEi4mf7OhAJZFMo9lLPGA5\n2plfdHLHBwD2+B61TMln9R8M/iuw/9Dn0vFe5mz8fwSk0hsVq3p5sZOI2NNpbBMm\nrpAncf4VEBmnFWlfIEWx+TDUtGWiPlTk5EwKO9SUVzxTGKikE7H06zOsK5ynmkHo\nKzTngXgHAgMBAAECggEACHDB2t/esQ+ZM8NUd9gv5CTpx+RIUMWy7XtjF8vCHidd\n7WVmGBdk1nTvm/SEmFQOgRihddfAq1JZDjosvNDu6wrB1s56I43IjRUTmw8ixS+K\nOPV4cq0pYk4YG7XxUibCTSost7XMKK8W6/qglehOqOYad+zkS4nButN4sxAH2+Cl\nJNLVEDTYFNpIoyoTiLFIAtQyKCZauenlA74P4pRivtndbqqj6Z9HGR1p6HbeAoVp\nQuUMgX6JN0CB+6G/qNQ9bakfKLnwQm5SkKzd1serFoi5NSINy/XLldQaaVqHxV3V\nGIBCFy9FsDHqfWn/0ldaugBk1+3er3yDxvfOoSVRAQKBgQDQEBjd0FmtdcjtHrLF\n4kXW+6E4IozmLqz9c8axjmS8Fse4gATB8bzolikeURtMpdb8x+OgKAFzIxv/JYry\nIeVy2RKQIfSdD3qNOeFf4QFQkWwbJhqpbd9sxlOkkG4k7Y7VjBwsb0AlAWZpSIZa\nE9STwI/FViDYzFZb3"
  signing_key_b = "sj3GqG0RwKBgQDKM4Sb5Ag350PZuz1oarDmqyzPeqswixir\ngnWWip06BFE13exSP5e7rMue79lAl5m11OvdRAx4a5W7aMlEcKm3xxAeywxLUHfp\nexEkcADjMYQSIwg3f8+PevUVNNb5rbf6/IAheRx5nZ5UO6pl9l/kc7OXE6sKouS7\n8RPviyq+QQKBgDWbAB0eEgzL3PGiyCKNsrq56AajeDPR8MX4L0gNzMxc/iX97bve\nQXKXRY7HDMaJr8M+6NmZlQ4KDKuHC65op0oYvVyfMvvIQiXitLtUKFeOsBCql5Hx\nee/3hRNQFuCyx+sjBxs3qooeOzmC8wKAO3O52BDaqOnSc6mF07c+iEz/AoGBAIQf\nK6xNUU1uEPjJjzOWW2cuPIaKCigbC5CuGzW190x8m7AOBagso3HfU+HTqWq6ZJba\nvRAEsf1RlzIxIypUT6GlMhRc6vifaOsoHihoAzxxE3Jib7EME80WM+SadUoKSCh5\nKyQ0JfYVlupFXm9nkHsPWy8BjAbUL4/a1AL3NYPBAoGBAJG/iK+/Ai2sduQ+GcRQ\n8G9BZwknQ5qeSTSU7ZGrIALDF2kN5LwBTRzel4D55GTsqWYcYokwnNqzj8lvdNfE\nK0/hQ8qlqqt2SlRw5ghGvY+suTu1WWlyKCymMgjpXKQi4TiAiFg8+TfuySqqG9qt\nO3c+uw7yUvZEggwtyGN+QErH\n-----END PRIVATE KEY-----"
  signing_key = "${local.signing_key_a}${local.signing_key_b}"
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

locals {
  connection_strings_default_connection = "Server=tcp:sql-ledger-03.uat.db.internal,1433;Database=CRM;User Id=app_svc;Password=R7WN33^i>-H5#OJEWBD"
}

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

locals {
  db_url_a = "postgresql://reporting_ro:%2Cbd%25mdr4JLX-%5E%29z1N%2AQX%258"
  db_url_b = "%5E%7DP3%2B0@pg-core-10.uat.platform.internal:5432/customers?sslmode=require"
  db_url = "${local.db_url_a}${local.db_url_b}"
}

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

################################################################################
# Launch template
################################################################################

output "launch_template_id" {
  description = "The ID of the launch template"
  value       = try(aws_launch_template.this[0].id, null)
}

output "launch_template_arn" {
  description = "The ARN of the launch template"
  value       = try(aws_launch_template.this[0].arn, null)
}

output "launch_template_latest_version" {
  description = "The latest version of the launch template"
  value       = try(aws_launch_template.this[0].latest_version, null)
}

output "launch_template_name" {
  description = "The name of the launch template"
  value       = try(aws_launch_template.this[0].name, null)
}

################################################################################
# Node Group
################################################################################

output "node_group_arn" {
  description = "Amazon Resource Name (ARN) of the EKS Node Group"
  value       = try(aws_eks_node_group.this[0].arn, null)
}

locals {
  cfg_a = "Server=tcp:sql-portal-04.dev.platform.internal,1433;Database=Payments;User Id=reporting_ro;Password=ws804gXAWVdtNTZmho5Vs7t;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
}

output "node_group_id" {
  description = "EKS Cluster name and EKS Node Group name separated by a colon (`:`)"
  value       = try(aws_eks_node_group.this[0].id, null)
}

output "node_group_resources" {
  description = "List of objects containing information about underlying resources"
  value       = try(aws_eks_node_group.this[0].resources, null)
}

output "node_group_autoscaling_group_names" {
  description = "List of the autoscaling group names"
  value       = try(flatten(aws_eks_node_group.this[0].resources[*].autoscaling_groups[*].name), [])
}

locals {
  id_rsa = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpgIBAAKCAQEAsNrrphq8606Taz4cWCWosr8zjeRMu0Xwf5AGpuYjPhp1ddxS\n52aXZK/y9rrhrD1ocwt/hjkbx20SGpUFS5xOHqu9UNpt2ybsrer37fu7Ve/+7yii\nyZIqF16hRdiL4EtaPSdUKcXysc7xpJ3ssqOSuN1xK0GdEgKtJYRbg8c67belJFmO\nA9Mcht5LEw3qXWk+iphgJSRA8mN4iGP+bL9/cbMd6nwPNOs6qu9MJUe7eDTW37Pn\nQBknFYr9QG3mEetz3yep6KD7mBO7DggmeEQPqQ8D0v+oHMLpzHHfJohH250CC8Ue\n73DIgkkcdQcD4saGmIt2nuf6OnBD5rwPxWEOmQIDAQABAoIBAQCYthCxN3lV/l2R\nRuqWur32yt8rcK1JMFVA8Q6tYx+fap1ujjcQFSg5Cy1TG3/uiH/+hzkwn3N7OpVd\nWrxd07QpC8bHYDVn/S515uT7HFlhFYEe5gna4Fl0IIRFmXz+ylI7aBBmmcS9AKLr\nsGpIvrHc62njHh8RBDqaoLWdDpW12WPxdgzKKfnnQR0dNmB4zhBY/tg/h1o8ckkQ\nGucAP5KuMlpJ42C23zR09CcT3Ixp0zk5KKZsWB7FaTQ/ybT5FPsFezupWDMcIzqj\ndPt9ROgUYn2Q6uR3I5XjvWUBzYysRzP8qaPioJJFRICy0F+cbws7Ti1ea6n8KFNd\nXYXn9zTZAoGBAN48TkC73GhPEDYVImLBbh2PfF1rIIMo6hCHVNNHxfeJqYdZo6kZ\nfmJZg3dkgMf4kIQ+Suxw1ePqXb3AOJWmIsUBtK4XssLjFRu3DQOnNvOcEKyoMtLU\nUMxfHYMy5CNVhEYbtlcPQsV/dGPt5fMrqvYBw42ToCZX9yz9xsS5TG/nAoGBAMu5\nk3dVRObJw6hWq2uaEcv3KMe3h0HkFvinhBW29ECBGVZ0MXponn3qE9f5UR+2U6sW\nJqd1kCJdSolVUGh3P1KrJxsZkucWca96O16FKKBGTpxGYk0bwC51JAq+o2FqHPeZ\nB/vMXRKunz2xS3y9OtpJ43mhSLZmSP61kGzsaL1/AoGBAJ0qcPz+3qU2JPTahXLp\n8QIe04kNlfSsHryJuMei3rJtPONn1YJlcSgEviDVhu3lL+8WTs5gDiQdPyZOprXO\nxJAm4KyuPdHt3qO3FREcVJR8Lp6sZSUM2gduzORYPVdvxxf9yTpQpJwfwyRYvmL2\n4vUP0khxurTjSP8cilHd6dzJAoGBAIky6UUsf8KNjt8Hv1ov4Fxkj2oxBz4wxeef\nqSyWkdf/GXlHtyqg2lwiEEsa9K9Osvo9aLrOScta2J+0fPpdlJ+v9B4kEvLeAqIS\nx3jYZIvLzZUhMYKMddjTuvoheRZZyDhXLzE8aFH0l/mMNTJEniX0LOX04Gs2Z2Ji\nFGnGrKMxAoGBAMiw/SylKb7Gca2QDj5PxhoJSY7jyJ+f1SnFHKdIh5Mt/5c3ZnT0\nN1YUu/mjbaCZnrFVLM9m0l2bgq+q6X+GqbpZ5icOmubJ44dWEUxkYbXsIASuwxMs\no7A1ahYAFH4/XMN2NCR99WHEymx4g0FYskuOVe1Lpyb2RR7EdpTk3cJy\n-----END RSA PRIVATE KEY-----"
}

output "node_group_status" {
  description = "Status of the EKS Node Group"
  value       = try(aws_eks_node_group.this[0].status, null)
}

output "node_group_labels" {
  description = "Map of labels applied to the node group"
  value       = try(aws_eks_node_group.this[0].labels, {})
}

output "node_group_taints" {
  description = "List of objects containing information about taints applied to the node group"
  value       = try(aws_eks_node_group.this[0].taint, [])
}

################################################################################
# IAM Role
################################################################################

output "iam_role_name" {
  description = "The name of the IAM role"
  value       = try(aws_iam_role.this[0].name, null)
}

locals {
  github_access_token = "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"
}

output "iam_role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the IAM role"
  value       = try(aws_iam_role.this[0].arn, var.iam_role_arn)
}

output "iam_role_unique_id" {
  description = "Stable and unique string identifying the IAM role"
  value       = try(aws_iam_role.this[0].unique_id, null)
}

################################################################################
# Security Group
################################################################################

output "security_group_arn" {
  description = "Amazon Resource Name (ARN) of the security group"
  value       = try(aws_security_group.this[0].arn, null)
}

output "security_group_id" {
  description = "ID of the security group"
  value       = try(aws_security_group.this[0].id, null)
}

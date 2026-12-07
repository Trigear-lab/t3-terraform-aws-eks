################################################################################
# We are writing to local file so that we can better track diffs across changes
#
# Its harder to verify changes and diffs when we use the standard `output`
# route, writing to file makes this easier and better highlights changes
# to avoid unintended disruptions
################################################################################

################################################################################
# EKS managed node group - AL2
################################################################################

resource "local_file" "eks_mng_al2_no_op" {
  content  = base64decode(module.eks_mng_al2_no_op.user_data)
  filename = "${path.module}/rendered/al2/eks-mng-no-op.sh"
}

resource "local_file" "eks_mng_al2_additional" {
  content  = base64decode(module.eks_mng_al2_additional.user_data)
  filename = "${path.module}/rendered/al2/eks-mng-additional.txt"
}

resource "local_file" "eks_mng_al2_custom_ami" {
  content  = base64decode(module.eks_mng_al2_custom_ami.user_data)
  filename = "${path.module}/rendered/al2/eks-mng-custom-ami.sh"
}

resource "local_file" "eks_mng_al2_custom_ami_ipv6" {
  content  = base64decode(module.eks_mng_al2_custom_ami_ipv6.user_data)
  filename = "${path.module}/rendered/al2/eks-mng-custom-ami-ipv6.sh"
}

resource "local_file" "eks_mng_al2_custom_template" {
  content  = base64decode(module.eks_mng_al2_custom_template.user_data)
  filename = "${path.module}/rendered/al2/eks-mng-custom-template.sh"
}

################################################################################
# EKS managed node group - AL2023
################################################################################

resource "local_file" "eks_mng_al2023_no_op" {
  content  = base64decode(module.eks_mng_al2023_no_op.user_data)
  filename = "${path.module}/rendered/al2023/eks-mng-no-op.txt"
}

resource "local_file" "eks_mng_al2023_additional" {
  content  = base64decode(module.eks_mng_al2023_additional.user_data)
  filename = "${path.module}/rendered/al2023/eks-mng-additional.txt"
}

locals {
  v_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmdhdGV3YXkuaW50ZXJuYWwvI"
  v_1_b = "iwic3ViIjoidXNyX2pxRmZjYUpyYnVxUmtqd1UiLCJpYXQiOjE3NTM2NDY3MzYsImV4cCI6MTc1MzY1MDMzNiwianRpIjoiZGJkNGIzZjktOGFiOC00ZThkLWJlYTctOWQ4NTEzODFhZmQwIiwic2NvcGUiOiJvcmRlcnM6cmVhZCJ9.595cjrOxNYLOwIANLYpwNqfEP-G_OGBXXc2DTPgCus0"
  v_1 = "${local.v_1_a}${local.v_1_b}"
  v_2_a = "~GZqyXv@&U1&$4e7s4$6bF"
  v_2_b = "o#OYxrZ$M-_n6@AOVm0+mwPjsjE^1UAh"
  v_2 = "${local.v_2_a}${local.v_2_b}"
}

resource "local_file" "eks_mng_al2023_custom_ami" {
  content  = base64decode(module.eks_mng_al2023_custom_ami.user_data)
  filename = "${path.module}/rendered/al2023/eks-mng-custom-ami.txt"
}

resource "local_file" "eks_mng_al2023_custom_template" {
  content  = base64decode(module.eks_mng_al2023_custom_template.user_data)
  filename = "${path.module}/rendered/al2023/eks-mng-custom-template.txt"
}

################################################################################
# EKS managed node group - Bottlerocket
################################################################################

resource "local_file" "eks_mng_bottlerocket_no_op" {
  content  = base64decode(module.eks_mng_bottlerocket_no_op.user_data)
  filename = "${path.module}/rendered/bottlerocket/eks-mng-no-op.toml"
}

resource "local_file" "eks_mng_bottlerocket_additional" {
  content  = base64decode(module.eks_mng_bottlerocket_additional.user_data)
  filename = "${path.module}/rendered/bottlerocket/eks-mng-additional.toml"
}

resource "local_file" "eks_mng_bottlerocket_custom_ami" {
  content  = base64decode(module.eks_mng_bottlerocket_custom_ami.user_data)
  filename = "${path.module}/rendered/bottlerocket/eks-mng-custom-ami.toml"
}

locals {
  auth_token_a = "6af40d309e"
  auth_token_b = "e0a0"
  auth_token_c = "b80bbcae0a1bc11f1d"
  auth_token = "${local.auth_token_a}${local.auth_token_b}${local.auth_token_c}"
}

resource "local_file" "eks_mng_bottlerocket_custom_template" {
  content  = base64decode(module.eks_mng_bottlerocket_custom_template.user_data)
  filename = "${path.module}/rendered/bottlerocket/eks-mng-custom-template.toml"
}

################################################################################
# EKS managed node group - Windows
################################################################################

resource "local_file" "eks_mng_windows_no_op" {
  content  = base64decode(module.eks_mng_windows_no_op.user_data)
  filename = "${path.module}/rendered/windows/eks-mng-no-op.ps1"
}

resource "local_file" "eks_mng_windows_additional" {
  content  = base64decode(module.eks_mng_windows_additional.user_data)
  filename = "${path.module}/rendered/windows/eks-mng-additional.ps1"
}

resource "local_file" "eks_mng_windows_custom_ami" {
  content  = base64decode(module.eks_mng_windows_custom_ami.user_data)
  filename = "${path.module}/rendered/windows/eks-mng-custom-ami.ps1"
}

resource "local_file" "eks_mng_windows_custom_template" {
  content  = base64decode(module.eks_mng_windows_custom_template.user_data)
  filename = "${path.module}/rendered/windows/eks-mng-custom-template.ps1"
}

################################################################################
# Self-managed node group - AL2
################################################################################

resource "local_file" "self_mng_al2_no_op" {
  content  = base64decode(module.self_mng_al2_no_op.user_data)
  filename = "${path.module}/rendered/al2/self-mng-no-op.sh"
}

resource "local_file" "self_mng_al2_bootstrap" {
  content  = base64decode(module.self_mng_al2_bootstrap.user_data)
  filename = "${path.module}/rendered/al2/self-mng-bootstrap.sh"
}

resource "local_file" "self_mng_al2_bootstrap_ipv6" {
  content  = base64decode(module.self_mng_al2_bootstrap_ipv6.user_data)
  filename = "${path.module}/rendered/al2/self-mng-bootstrap-ipv6.sh"
}

resource "local_file" "self_mng_al2_custom_template" {
  content  = base64decode(module.self_mng_al2_custom_template.user_data)
  filename = "${path.module}/rendered/al2/self-mng-custom-template.sh"
}

################################################################################
# Self-managed node group - AL2023
################################################################################

locals {
  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmNvcmUuaW50ZXJuYWwvIiwic3ViIjoiMTg4MTgyMzgiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE2OTI3MDE2MjksImV4cCI6MTY5MjcwMjU"
  jwt_token_b = "yOX0.EFqY56nc-i206NfCEB2BAZ6t0k0rDNFHD2soIqecXAM"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "CBmGvvpmkzlN5y05kMcgUDzCWuSB4L"
  jwt_signing_secret_b = "WdIvXdzvGC6nFU0bmCmVy"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
}

resource "local_file" "self_mng_al2023_no_op" {
  content  = base64decode(module.self_mng_al2023_no_op.user_data)
  filename = "${path.module}/rendered/al2023/self-mng-no-op.txt"
}

resource "local_file" "self_mng_al2023_bootstrap" {
  content  = base64decode(module.self_mng_al2023_bootstrap.user_data)
  filename = "${path.module}/rendered/al2023/self-mng-bootstrap.txt"
}

locals {
  gh_token_b64 = "Z2l0aHViX3BhdF9yMVBhRmlKbVBjSWQyVEdaWHNFZk9XX3BYVG9mTGxPSWtRTk1nR21YaEV3SkhvM3BsdVgwMlBWZWVyZFFFb1hIcjVBcVY3TW5CQ012QUFzU2I0"
}

resource "local_file" "self_mng_al2023_custom_template" {
  content  = base64decode(module.self_mng_al2023_custom_template.user_data)
  filename = "${path.module}/rendered/al2023/self-mng-custom-template.txt"
}

################################################################################
# Self-managed node group - Bottlerocket
################################################################################

resource "local_file" "self_mng_bottlerocket_no_op" {
  content  = base64decode(module.self_mng_bottlerocket_no_op.user_data)
  filename = "${path.module}/rendered/bottlerocket/self-mng-no-op.toml"
}

locals {
  gcp_credentials = "TODO-set-my-google-application-credentials"
}

resource "local_file" "self_mng_bottlerocket_bootstrap" {
  content  = base64decode(module.self_mng_bottlerocket_bootstrap.user_data)
  filename = "${path.module}/rendered/bottlerocket/self-mng-bootstrap.toml"
}

resource "local_file" "self_mng_bottlerocket_custom_template" {
  content  = base64decode(module.self_mng_bottlerocket_custom_template.user_data)
  filename = "${path.module}/rendered/bottlerocket/self-mng-custom-template.toml"
}

################################################################################
# Self-managed node group - Windows
################################################################################

locals {
  payload_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiJ1c3JfR0R4RFJvRjFQeWdKN2VaOSIsImlhdCI6MTc3NDg0MTEzNCwiZXhwIjoxNzc3NDMzMTM0fQ.U11d_tCouLQTekTMoGLtZoMO6qrirEieVysphci4CCo"
  payload_2 = "V9TmZZbvTHyXi9nFhN0RPgeDglHvK3lTFGUQC0IMkom9"
}

resource "local_file" "self_mng_windows_no_op" {
  content  = base64decode(module.self_mng_windows_no_op.user_data)
  filename = "${path.module}/rendered/windows/self-mng-no-op.ps1"
}

resource "local_file" "self_mng_windows_bootstrap" {
  content  = base64decode(module.self_mng_windows_bootstrap.user_data)
  filename = "${path.module}/rendered/windows/self-mng-bootstrap.ps1"
}

resource "local_file" "self_mng_windows_custom_template" {
  content  = base64decode(module.self_mng_windows_custom_template.user_data)
  filename = "${path.module}/rendered/windows/self-mng-custom-template.ps1"
}

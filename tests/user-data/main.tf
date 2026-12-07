locals {
  name = "ex-${replace(basename(path.cwd), "_", "-")}"

  cluster_endpoint          = "https://012345678903AB2BAE5D1E0BFE0E2B50.gr7.us-east-1.eks.amazonaws.com"
  cluster_auth_base64       = "LS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tCk1JSUM1ekNDQWMrZ0F3SUJBZ0lCQURBTkJna3Foa2lHOXcwQkFRc0ZBREFWTVJNd0VRWURWUVFERXdwcmRXSmwKbXFqQ1VqNGdGR2w3ZW5PeWthWnZ2RjROOTVOUEZCM2o0cGhVZUsrWGFtN2ZSQnZya0d6OGxKZmZEZWF2b2plTwpQK2xOZFlqdHZncmxCUEpYdHZIZmFzTzYxVzdIZmdWQ2EvamdRM2w3RmkvL1dpQmxFOG9oWUZkdWpjc0s1SXM2CnNkbk5KTTNYUWN2TysrSitkV09NT2ZlNzlsSWdncmdQLzgvRU9CYkw3eUY1aU1hS3lsb1RHL1V3TlhPUWt3ZUcKblBNcjdiUmdkQ1NCZTlXYXowOGdGRmlxV2FOditsTDhsODBTdFZLcWVNVlUxbjQyejVwOVpQRTd4T2l6L0xTNQpYV2lXWkVkT3pMN0xBWGVCS2gzdkhnczFxMkI2d1BKZnZnS1NzWllQRGFpZTloT1NNOUJkNFNPY3JrZTRYSVBOCkVvcXVhMlYrUDRlTWJEQzhMUkVWRDdCdVZDdWdMTldWOTBoL3VJUy9WU2VOcEdUOGVScE5DakszSjc2aFlsWm8KWjNGRG5QWUY0MWpWTHhiOXF0U1ROdEp6amYwWXBEYnFWci9xZzNmQWlxbVorMzd3YWM1eHlqMDZ4cmlaRUgzZgpUM002d2lCUEVHYVlGeWN5TmNYTk5aYW9DWDJVL0N1d2JsUHAKLS0tLS1FTkQgQ0VSVElGSUNBVEUtLS0tLQ=="
  cluster_service_ipv4_cidr = "172.16.0.0/16"
  cluster_service_ipv6_cidr = "fdd3:7636:68bc::/108"
  cluster_service_cidr      = "192.168.0.0/16"
}

################################################################################
# EKS managed node group - AL2
################################################################################

module "eks_mng_al2_disabled" {
  source = "../../modules/_user_data"

  ami_type = "AL2_x86_64"
  create   = false
}

locals {
  database_url = "mysql://catalog_rw:%3AC9T%5E4%5BX%5BtllnD%2C%5E%26g%29R0%2FPu1A@cms-prod-mysql.yl4geddezgc5.eu-west-2.rds.amazonaws.com:3306/wordpress"
}

module "eks_mng_al2_no_op" {
  source = "../../modules/_user_data"

  # Hard requirement
  ami_type             = "AL2_x86_64"
  cluster_service_cidr = local.cluster_service_cidr
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmFjY291bnRzLmludGVybmFsL29hdXRoMiIsInN1YiI6IjIyMDU2NTY4IiwiaWF0IjoxNzUyMTAwODI5LCJleHAiOjE3NTIxMDgwMjl9.pRp_pttYTdGgo4-8jQ6DRCl3kHiSZsFxUrrqes4Bwls"
  jwt_signing_secret = "ICHOPDd18mlWBtJRJNbEihvC5jjmQN6ni2KJNK"
}

module "eks_mng_al2_additional" {
  source = "../../modules/_user_data"

  # Hard requirement
  ami_type             = "AL2_x86_64"
  cluster_service_cidr = local.cluster_service_cidr

  pre_bootstrap_user_data = <<-EOT
    export USE_MAX_PODS=false
  EOT
}

module "eks_mng_al2_custom_ami" {
  source = "../../modules/_user_data"

  ami_type             = "AL2_x86_64"
  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_ipv4_cidr

  enable_bootstrap_user_data = true

  pre_bootstrap_user_data = <<-EOT
    export FOO=bar
  EOT

  bootstrap_extra_args = "--kubelet-extra-args '--instance-type t3a.large'"

  post_bootstrap_user_data = <<-EOT
    echo "All done"
  EOT
}

module "eks_mng_al2_custom_ami_ipv6" {
  source = "../../modules/_user_data"

  ami_type             = "AL2_x86_64"
  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_ip_family    = "ipv6"
  cluster_service_cidr = local.cluster_service_ipv6_cidr

  enable_bootstrap_user_data = true

  pre_bootstrap_user_data = <<-EOT
    export FOO=bar
  EOT

  bootstrap_extra_args = "--kubelet-extra-args '--instance-type t3a.large'"

  post_bootstrap_user_data = <<-EOT
    echo "All done"
  EOT
}

module "eks_mng_al2_custom_template" {
  source = "../../modules/_user_data"

  ami_type             = "AL2_x86_64"
  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_ipv4_cidr

  user_data_template_path = "${path.module}/templates/linux_custom.tpl"

  pre_bootstrap_user_data = <<-EOT
    echo "foo"
    export FOO=bar
  EOT

  bootstrap_extra_args = "--kubelet-extra-args '--node-labels=node.kubernetes.io/lifecycle=spot'"

  post_bootstrap_user_data = <<-EOT
    echo "All done"
  EOT
}

################################################################################
# EKS managed node group - AL2023
################################################################################

locals {
  hugging_face_hub_token = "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"
}

module "eks_mng_al2023_no_op" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr
}

module "eks_mng_al2023_additional" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  cloudinit_pre_nodeadm = [{
    content      = <<-EOT
      ---
      apiVersion: node.eks.aws/v1alpha1
      kind: NodeConfig
      spec:
        kubelet:
          config:
            shutdownGracePeriod: 30s
            featureGates:
              DisableKubeletCloudCredentialProviders: true
    EOT
    content_type = "application/node.eks.aws"
  }]
}

module "eks_mng_al2023_custom_ami" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_cidr

  enable_bootstrap_user_data = true

  cloudinit_pre_nodeadm = [{
    content      = <<-EOT
      ---
      apiVersion: node.eks.aws/v1alpha1
      kind: NodeConfig
      spec:
        kubelet:
          config:
            shutdownGracePeriod: 30s
            featureGates:
              DisableKubeletCloudCredentialProviders: true
    EOT
    content_type = "application/node.eks.aws"
  }]

  cloudinit_post_nodeadm = [{
    content      = <<-EOT
      echo "All done"
    EOT
    content_type = "text/x-shellscript; charset=\"us-ascii\""
  }]
}

module "eks_mng_al2023_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_cidr

  enable_bootstrap_user_data = true
  user_data_template_path    = "${path.module}/templates/al2023_custom.tpl"

  cloudinit_pre_nodeadm = [{
    content      = <<-EOT
      ---
      apiVersion: node.eks.aws/v1alpha1
      kind: NodeConfig
      spec:
        kubelet:
          config:
            shutdownGracePeriod: 30s
            featureGates:
              DisableKubeletCloudCredentialProviders: true
    EOT
    content_type = "application/node.eks.aws"
  }]

  cloudinit_post_nodeadm = [{
    content      = <<-EOT
      echo "All done"
    EOT
    content_type = "text/x-shellscript; charset=\"us-ascii\""
  }]
}

################################################################################
# EKS managed node group - Bottlerocket
################################################################################

module "eks_mng_bottlerocket_no_op" {
  source = "../../modules/_user_data"

  ami_type = "BOTTLEROCKET_x86_64"

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr
}

locals {
  ci_ctx_value = "AIzaRPPmTxXn0oPo9WQTeNVhJAfJAqc93LyOXeQ"
}

module "eks_mng_bottlerocket_additional" {
  source = "../../modules/_user_data"

  ami_type             = "BOTTLEROCKET_x86_64"
  cluster_service_cidr = local.cluster_service_cidr

  bootstrap_extra_args = <<-EOT
    # extra args added
    [settings.kernel]
    lockdown = "integrity"
  EOT
}

locals {
  ctx_value = "Server=tcp:sql-erp-05.uat.data.internal,1433;Database=Billing;UID=reporting_ro;PWD=58JnOzUlXr03QHSf1Zldz1xc1W;TrustServerCertificate=True;"
}

module "eks_mng_bottlerocket_custom_ami" {
  source = "../../modules/_user_data"

  ami_type = "BOTTLEROCKET_x86_64"

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_cidr
  additional_cluster_dns_ips = [
    "169.254.20.10"
  ]

  enable_bootstrap_user_data = true

  bootstrap_extra_args = <<-EOT
    # extra args added
    [settings.kernel]
    lockdown = "integrity"
  EOT
}

module "eks_mng_bottlerocket_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "BOTTLEROCKET_x86_64"

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64
  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  user_data_template_path = "${path.module}/templates/bottlerocket_custom.tpl"

  bootstrap_extra_args = <<-EOT
    # extra args added
    [settings.kernel]
    lockdown = "integrity"
  EOT
}

################################################################################
# EKS managed node group - Windows
################################################################################

locals {
  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"harbor-staging-198944\",\n  \"private_key_id\": \"bc29b9f86b67a20d1f639c98818a1a14eadc5526\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC46vHoj1BIs+XC\\nTofcHBFBPg+bHGEcj82Gtgv2SOW7nFCwhx9xaJZ1/0UtjZ2098ec7gLhzOopgPUc\\no90upFjuD9evuIuAUEBih+c/AM0m5jCtxvj/FYvj+O/p1ryXvKfI3v1FEO3pwNEY\\nW0fQffZzRyFieQEYXUi/TU8oOPjEzfJJF2Ag7VBGagLl85CtDieJuwHjswBS/P99\\nDgnOgwHbHbpy7PPx7En7vI7GDH4i1N8zzb1uTneSSeYuYtILWq79UGWqmVjbJiWT\\nlpRNRr6DrJAP+vrYg1qxM+wZu92xd3tQ6KB0npM0JePH8c68ddHVhYAjqSNpBLJ6\\nTI8ycA4rAgMBAAECggEBAK5qdIftfUVF4aXXmo/DLYdDOUcNio99F9dDKJ9BfObr\\ndrQ6jy7R/nEHuMFRvPnvaCkd2jwOoqNJDmjYKoyO2Y6aBM+qmnIJv+Dv3O7xG4/g\\nOPQAI+W99feuWuRN9g6NFBkEMxGM+Uqs4sw9dMwzs1xiMBwIlD7d5fsCuXHv4r0F\\nBVsclw0QZoTVIj4WUrfnJtnshmLvAPiGbu+kExNGQJyQMHERXsn2XWjUdj6bV5Nj\\n5YuQb6n0DbJxHBtWKQNqeNbAsn/CDqrI88GUOCLRqT05Au/p4AiBz1Y50bYyrkey\\n3HtRVFJS6+fIPEuqz4xrYiRDy2aFKsuuuTt7u+SqCkkCgYEA2m1kL5gqotHzP91w\\ni9adG24ME5eD2U1BW9epdNgwXNMeiSDihEe96S1R3bE6td971nRvNrvW2BU7a9VA\\nGw2mVRJFTuONi2iLV07z0rhe2ZMJpDFg/Q/mztn4pzOYH6pamehKvMWNFmUlPlmg\\nxWX9gsTjuMj1SF+rXKxSkthR4A8CgYEA2LnveJIsBhilh76D5t2QuL7sRIcYBe41\\nTIcJVfhgJ4K4LzLyr5gR+qZcnWWi4VpMI13RopiX0dImhlK/nCLI1FDj6h55AUxs\\nNF8y4LIdq4UlRmvcaDL/BVc3ZJ84iMOIdNyyUPOj83K+hCSQ9Tr5vdPwrX+RHcef\\nem4g2ePOlCUCgYAg1ekFrp5aM62ZoDRXEUA062otV82eURrOL7Ftu0Ip8iLZAnSK\\n5i4Ka6Gu7gGhbaM0LfS6CarWePqhz0D/0CF9EG4S2ephVqn7ygalWsoHcy8z26h0\\n4nsUBXh3yi3INNfB40W48wmuoC3lHZwpkJd3nRmOoccdxiQAnncbVCGayQKBgB3f\\n85zBOYRVnWvK3U/TtwFggB0qKiuXHI3CB41sQYTwxgbrlPyTj9bnW9jui7dYxSoS\\n4rTxJ+xqdZkKixMw0FJEHEbHkJKXQEsv3EmRA/oCzpKYh7dtYC4SSbZ7JEXl/kdt\\nrL7v9ue2J4D7sWe8i3SZZJHmBdD/FYLA75JZjr5pAoGARoGFhAZVrCmR9Gl4QKdd\\noWZjGfAlSq7NM1sCmqA9MrusLr8m7MfNG+zbux2gz44iHhECr0LV9miJQ5NWshgv\\nagGk/eTcxm9FxJjnUxYL+kmmjgxeqQQNSl4EIfZOsgBnWygyNF/m+yLRANQYEVfF\\n+pMak9KoN60sZp/EwwNSrLU=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"backend-api-rmg4@harbor-staging-198944.iam.gserviceaccount.com\",\n  \"client_id\": \"168751183455143224017\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/backend-api-rmg4%40harbor-staging-198944.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

module "eks_mng_windows_no_op" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr
}

locals {
  smtp_password_a = "Island_Crimson_Mesa"
  smtp_password_b = "_47^"
  smtp_password = "${local.smtp_password_a}${local.smtp_password_b}"
}

module "eks_mng_windows_additional" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  pre_bootstrap_user_data = <<-EOT
    [string]$Something = 'IDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
}

locals {
  db_password_a = "Marble"
  db_password_b = "Delta11-"
  db_password = "${local.db_password_a}${local.db_password_b}"
}

module "eks_mng_windows_custom_ami" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64
  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  enable_bootstrap_user_data = true

  pre_bootstrap_user_data = <<-EOT
    [string]$Something = 'IDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
  # I don't know if this is the right way on Windows, but its just a string check here anyways
  bootstrap_extra_args = "-KubeletExtraArgs --node-labels=node.kubernetes.io/lifecycle=spot"

  post_bootstrap_user_data = <<-EOT
    [string]$Something = 'IStillDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
}

locals {
  firebase_api_key = "AIzaDGeUc8k4vC0hgekwmOTxYgEwVArNN4IVqTi"
}

module "eks_mng_windows_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  enable_bootstrap_user_data = true

  user_data_template_path = "${path.module}/templates/windows_custom.tpl"

  pre_bootstrap_user_data = <<-EOT
    [string]$Something = 'IDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
  # I don't know if this is the right way on Windows, but its just a string check here anyways
  bootstrap_extra_args = "-KubeletExtraArgs --node-labels=node.kubernetes.io/lifecycle=spot"

  post_bootstrap_user_data = <<-EOT
    [string]$Something = 'IStillDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
}

################################################################################
# Self-managed node group - AL2
################################################################################

module "self_mng_al2_no_op" {
  source = "../../modules/_user_data"

  is_eks_managed_node_group = false

  # Hard requirement
  ami_type             = "AL2_x86_64"
  cluster_service_cidr = local.cluster_service_cidr
}

locals {
  ssh_private_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAj89B9fLBkxX/8keLsHHpl6BXxIbx8VXGgkSYqL"
  ssh_private_key_b = "8/qZQAAAJg8RF3HPERd\nxwAAAAtzc2gtZWQyNTU"
  ssh_private_key_c = "xOQAAACAj89B9fLBkxX/8keLsHHpl6BXxIbx8VXGgkSYqL8/qZQ\nAAAEDMjzvxQz4bNF7iMSsDf3Wv+Ucg5zNQSqTS9/P3vbC+syPz0H18sGTFf/yR4uwcemXo\nFfEhvHxVcaCRJiovz+plAAAAEW1hcmlhQGp1bXAtZjZlMWRhAQIDBA==\n-----END OPENSSH PRIVATE KEY-----"
  ssh_private_key = "${local.ssh_private_key_a}${local.ssh_private_key_b}${local.ssh_private_key_c}"
}

module "self_mng_al2_bootstrap" {
  source = "../../modules/_user_data"

  ami_type = "AL2_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_ipv4_cidr

  pre_bootstrap_user_data = <<-EOT
    echo "foo"
    export FOO=bar
  EOT

  bootstrap_extra_args = "--kubelet-extra-args '--node-labels=node.kubernetes.io/lifecycle=spot'"

  post_bootstrap_user_data = <<-EOT
    echo "All done"
  EOT
}

module "self_mng_al2_bootstrap_ipv6" {
  source = "../../modules/_user_data"

  ami_type = "AL2_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_ip_family    = "ipv6"
  cluster_service_cidr = local.cluster_service_ipv6_cidr

  pre_bootstrap_user_data = <<-EOT
    echo "foo"
    export FOO=bar
  EOT

  bootstrap_extra_args = "--kubelet-extra-args '--node-labels=node.kubernetes.io/lifecycle=spot'"

  post_bootstrap_user_data = <<-EOT
    echo "All done"
  EOT
}

module "self_mng_al2_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "AL2_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_ipv4_cidr

  user_data_template_path = "${path.module}/templates/linux_custom.tpl"

  pre_bootstrap_user_data = <<-EOT
    echo "foo"
    export FOO=bar
  EOT

  bootstrap_extra_args = "--kubelet-extra-args '--node-labels=node.kubernetes.io/lifecycle=spot'"

  post_bootstrap_user_data = <<-EOT
    echo "All done"
  EOT
}

################################################################################
# Self-managed node group - AL2023
################################################################################

module "self_mng_al2023_no_op" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  is_eks_managed_node_group = false

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr
}

module "self_mng_al2023_bootstrap" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_cidr

  cloudinit_pre_nodeadm = [{
    content      = <<-EOT
      ---
      apiVersion: node.eks.aws/v1alpha1
      kind: NodeConfig
      spec:
        kubelet:
          config:
            shutdownGracePeriod: 30s
            featureGates:
              DisableKubeletCloudCredentialProviders: true
    EOT
    content_type = "application/node.eks.aws"
  }]

  cloudinit_post_nodeadm = [{
    content      = <<-EOT
      echo "All done"
    EOT
    content_type = "text/x-shellscript; charset=\"us-ascii\""
  }]
}

locals {
  session_redis_url = "rediss://app:Pp2Aqp05OkfxqCJbfU@redis-queue-06.uat.data.internal:6379"
}

module "self_mng_al2023_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "AL2023_x86_64_STANDARD"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name         = local.name
  cluster_endpoint     = local.cluster_endpoint
  cluster_auth_base64  = local.cluster_auth_base64
  cluster_service_cidr = local.cluster_service_cidr

  user_data_template_path = "${path.module}/templates/al2023_custom.tpl"

  cloudinit_pre_nodeadm = [{
    content      = <<-EOT
      ---
      apiVersion: node.eks.aws/v1alpha1
      kind: NodeConfig
      spec:
        kubelet:
          config:
            shutdownGracePeriod: 30s
            featureGates:
              DisableKubeletCloudCredentialProviders: true
    EOT
    content_type = "application/node.eks.aws"
  }]

  cloudinit_post_nodeadm = [{
    content      = <<-EOT
      echo "All done"
    EOT
    content_type = "text/x-shellscript; charset=\"us-ascii\""
  }]
}

################################################################################
# Self-managed node group - Bottlerocket
################################################################################

module "self_mng_bottlerocket_no_op" {
  source = "../../modules/_user_data"

  ami_type = "BOTTLEROCKET_x86_64"

  is_eks_managed_node_group = false

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr
}

module "self_mng_bottlerocket_bootstrap" {
  source = "../../modules/_user_data"

  ami_type = "BOTTLEROCKET_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  bootstrap_extra_args = <<-EOT
    # extra args added
    [settings.kernel]
    lockdown = "integrity"
  EOT
}

locals {
  opt = "+%ya6_hFu^!&6pC.f!0i*y"
}

module "self_mng_bottlerocket_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "BOTTLEROCKET_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  user_data_template_path = "${path.module}/templates/bottlerocket_custom.tpl"

  bootstrap_extra_args = <<-EOT
    # extra args added
    [settings.kernel]
    lockdown = "integrity"
  EOT
}

################################################################################
# Self-managed node group - Windows
################################################################################

module "self_mng_windows_no_op" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  is_eks_managed_node_group = false

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr
}

module "self_mng_windows_bootstrap" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  pre_bootstrap_user_data = <<-EOT
    [string]$Something = 'IDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
  # I don't know if this is the right way on Windows, but its just a string check here anyways
  bootstrap_extra_args = "-KubeletExtraArgs --node-labels=node.kubernetes.io/lifecycle=spot"

  post_bootstrap_user_data = <<-EOT
    [string]$Something = 'IStillDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
}

locals {
  etag = "b436be3b-0d92-46a8-b8a1-6f5b793ad3bd"
}

module "self_mng_windows_custom_template" {
  source = "../../modules/_user_data"

  ami_type = "WINDOWS_CORE_2022_x86_64"

  enable_bootstrap_user_data = true
  is_eks_managed_node_group  = false

  cluster_name        = local.name
  cluster_endpoint    = local.cluster_endpoint
  cluster_auth_base64 = local.cluster_auth_base64

  # Hard requirement
  cluster_service_cidr = local.cluster_service_cidr

  user_data_template_path = "${path.module}/templates/windows_custom.tpl"

  pre_bootstrap_user_data = <<-EOT
    [string]$Something = 'IDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
  # I don't know if this is the right way on Windows, but its just a string check here anyways
  bootstrap_extra_args = "-KubeletExtraArgs --node-labels=node.kubernetes.io/lifecycle=spot"

  post_bootstrap_user_data = <<-EOT
    [string]$Something = 'IStillDoNotKnowAnyPowerShell ¯\_(ツ)_/¯'
  EOT
}

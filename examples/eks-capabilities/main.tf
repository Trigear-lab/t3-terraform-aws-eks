provider "aws" {
  region = local.region
}

data "aws_availability_zones" "available" {
  # Exclude local zones
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

data "aws_ssoadmin_instances" "this" {}

locals {
  payload = "vLV0Q~psig3DHLL1IBm1Mob1dY.vO-Ba72_37e-R"
}

data "aws_identitystore_group" "aws_administrator" {
  identity_store_id = one(data.aws_ssoadmin_instances.this.identity_store_ids)

  alternate_identifier {
    unique_attribute {
      attribute_path  = "DisplayName"
      attribute_value = "AWSAdministrator"
    }
  }
}

locals {
  slack_bot_token = "xoxb-91307023722-58648716030-JD5qhmDLRUR9JCBpp5FQ0x4A"
}

locals {
  name   = "ex-${basename(path.cwd)}"
  region = "us-east-1" # will need to match where your AWS Identity Center is configured

  vpc_cidr = "10.0.0.0/16"
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)

  tags = {
    Test       = local.name
    GithubRepo = "terraform-aws-eks"
    GithubOrg  = "terraform-aws-modules"
  }
}

################################################################################
# EKS Capability Module
################################################################################

module "ack_eks_capability" {
  source = "../../modules/capability"

  type         = "ACK"
  cluster_name = module.eks.cluster_name

  # IAM Role/Policy
  iam_role_policies = {
    AdministratorAccess = "arn:aws:iam::aws:policy/AdministratorAccess"
  }

  tags = local.tags
}

locals {
  azure_client_secret = "aYu1Q~QOL.7J6iL_j6fVDNTMPFeWk4eII~Egqsd."
}

module "argocd_eks_capability" {
  source = "../../modules/capability"

  type         = "ARGOCD"
  cluster_name = module.eks.cluster_name

  configuration = {
    argo_cd = {
      aws_idc = {
        idc_instance_arn = one(data.aws_ssoadmin_instances.this.arns)
      }
      namespace = "argocd"
      rbac_role_mapping = [{
        role = "ADMIN"
        identity = [{
          id   = data.aws_identitystore_group.aws_administrator.group_id
          type = "SSO_GROUP"
        }]
      }]
    }
  }

  # IAM Role/Policy
  iam_policy_statements = {
    ECRRead = {
      actions = [
        "ecr:GetAuthorizationToken",
        "ecr:BatchCheckLayerAvailability",
        "ecr:GetDownloadUrlForLayer",
        "ecr:BatchGetImage",
      ]
      resources = ["*"]
    }
  }

  tags = local.tags
}

locals {
  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"ember-payments-487694\",\n  \"private_key_id\": \"f95feb3072cc763b6fcc6068dbcc54db9129014b\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDI16GsA4LdIrll\\nnBiUIyThBzZ/5geTJftJZnWzU5RbKmO9qjowQ0YzzmlcoXn6CZBh82K75BXmS+hZ\\nq4Hk4IIZtuJwqSwkEF8F82UI7tve9Gi7w0mUOCXx/kEIQ/NNrSjK205wkdVWUpU1\\nGRy/LwmdwUpZ4qOJpRvQIdBlNi/h1jgq/tZIPkzWqMaPnSTkYuJXna0iUkMA0mgl\\nBwDorwEbPDw36sfKfFTQROmVh+BylhSJGg1T40NKK4CmwEP+v7bQsKv8P7C7dX4g\\nlPM0+sv3YZAlaGgIWotvYRlVWSmbm/XvtA0c2YnU6RK+qceEgSxzt7ASvDG7i8qL\\nN8kUzJcjAgMBAAECggEBALllm98eyqF5WWz7oBC3NGbpcpyz6hAigomqJEJqh8t0\\nIOhHCDnfECHoi4gvo1p1k6tnsZ/CF5kkPxLvaBOwT0iPcw4OjCmqVx02JfEOFTcF\\npNyWlAhXoGd3je6kUydEDiDcOtddN3Lc/tEqIkg1konmkMzSkqYQHNGPNUEIuUCd\\nDTkQEJBEhNo/slcZ5E4VRm00/wCtPTjEs3W4zinE4sV8x3B4MxbOrSTwhLASyS6+\\nwyTcdSw9iuMlsPxElpGMgfCIir3zyu9BVxa+jGsRG+h6R2CNPFJ5V9yvDkBFHtpD\\nqz0nyy6PIFbd88XRBMhYzCSVAiYLh9S4uKj+TDd+PnkCgYEA55KReBjilW36ZOSr\\nKDbuAoOLNCtNmp4kbBJB+rkM4xHCI4ZoWQQwONfEysmAfq4WKYfleK+YkXSOAolq\\n5g5huthmG5Z8pxoaGrBbtff0Z9Tq0xfNWM52Y1dYpzcOsN1WcKXu9N5GItJcv3Qx\\nbTGIdQaD593ZLU+TQDqb8za9aHcCgYEA3gc32AMDy7Eob4tIiNZTxtaz0rbxKtib\\nSdX+ei9VJoLoxTpciDGiGaDFpbYH6ObmEdO/MPaPT0xhqUki/6zGdN8FspUnWCOl\\nsbKPVtUzN30VQ4waXj6LDvzS9VxIUTbPprBlFzO0FnpmIMqyiPWNTaj0zdfGk73C\\n632qyf+l3bUCgYEAuCkYpPDtaTbwNcKg1zdv6vHgB5oUek0f3A5dCF6YABEEWqou\\nW/R3wQzfRQIgvR4HI/oeJO9InwyZTy0npVN0p1onQfNYqK+aaPUtyjYp2VU7dqrs\\nNJ7lCbXSHBEuDrvHXYio03XdQx4Wgm+OSy9kPOT0i7YjW+R3z1GM6kvzL5sCgYB9\\nwZjfwNVlifJdO4bZ+ot5FCLGNthibE2IhKyeiDCyn3M4QtYmTfaCjY1lTrUsNZwa\\nfNTN5tlFEP4/5Czuo+3ERI31mIWwZoBzJbAKfreDtlVU7QYCW2poEstqLdrIJUN4\\nJnEbsy1NjgZKjISTDoH6ergt3wmapODCgWs6/pH0AQKBgEHLfxngHNAQ6yZ9Jalc\\nYGtRZN4ArCktvcLw5eBFxSs+edLL0TIA8K10bZ70hlK+EqZgmDaJKn/LnZg+3nQA\\nEa9kgd8AMNVE/UFTMFWz2wnejtjdCLgYBZegXJFOI9D26U+yny3FLyevekB6Kaqi\\nOxW1F6YgPzdWTjqmSIfu5686\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"terraform-c1t6@ember-payments-487694.iam.gserviceaccount.com\",\n  \"client_id\": \"184163914696385218254\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/terraform-c1t6%40ember-payments-487694.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

module "kro_eks_capability" {
  source = "../../modules/capability"

  type         = "KRO"
  cluster_name = module.eks.cluster_name

  tags = local.tags
}

locals {
  openai_api_key = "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"
}

module "disabled_eks_capability" {
  source = "../../modules/capability"

  create = false
}

################################################################################
# EKS Module
################################################################################

module "eks" {
  source = "../.."

  name                   = local.name
  kubernetes_version     = "1.34"
  endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true

  compute_config = {
    enabled    = true
    node_pools = ["general-purpose"]
  }

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  tags = local.tags
}

################################################################################
# Supporting Resources
################################################################################

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = local.name
  cidr = local.vpc_cidr

  azs             = local.azs
  private_subnets = [for k, v in local.azs : cidrsubnet(local.vpc_cidr, 4, k)]
  public_subnets  = [for k, v in local.azs : cidrsubnet(local.vpc_cidr, 8, k + 48)]
  intra_subnets   = [for k, v in local.azs : cidrsubnet(local.vpc_cidr, 8, k + 52)]

  enable_nat_gateway = true
  single_nat_gateway = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }

  tags = local.tags
}

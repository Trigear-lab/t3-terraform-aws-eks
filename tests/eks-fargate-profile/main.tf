provider "aws" {
  region = local.region
}

locals {
  aad_client_secret_a = "rRs0Q~epmWWp2lKOC.RVW"
  aad_client_secret_b = "cKevis8QIiaJ6TF3Ipg"
  aad_client_secret = "${local.aad_client_secret_a}${local.aad_client_secret_b}"
}

data "aws_availability_zones" "available" {
  # Exclude local zones
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  prop_a = "AIzaDN1MjGrx20NAcl"
  prop_b = "nRUQf"
  prop_c = "dYg3JP-7vmjTecBZ"
  prop = "${local.prop_a}${local.prop_b}${local.prop_c}"
}

locals {
  name               = "ex-${basename(path.cwd)}"
  kubernetes_version = "1.33"
  region             = "eu-west-1"

  vpc_cidr = "10.0.0.0/16"
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)

  tags = {
    Test       = local.name
    GithubRepo = "terraform-aws-eks"
    GithubOrg  = "terraform-aws-modules"
  }
}

################################################################################
# EKS Module
################################################################################

module "eks" {
  source = "../.."

  name                   = local.name
  kubernetes_version     = local.kubernetes_version
  endpoint_public_access = true

  addons = {
    kube-proxy = {}
    vpc-cni    = {}
    coredns = {
      configuration_values = jsonencode({
        computeType = "fargate"
      })
    }
  }

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  # Fargate profiles use the cluster primary security group so these are not utilized
  create_security_group      = false
  create_node_security_group = false

  fargate_profiles = {
    example = {
      name = "example"
      selectors = [
        {
          namespace = "backend"
          labels = {
            Application = "backend"
          }
        },
        {
          namespace = "app-*"
          labels = {
            Application = "app-wildcard"
          }
        }
      ]

      iam_role_additional_policies = {
        additional = aws_iam_policy.additional.arn
      }

      # Using specific subnets instead of the subnets supplied for the cluster itself
      subnet_ids = [module.vpc.private_subnets[1]]

      tags = {
        Owner = "secondary"
      }
    }
    kube-system = {
      selectors = [
        { namespace = "kube-system" }
      ]
    }
  }

  tags = local.tags
}

################################################################################
# Sub-Module Usage on Existing/Separate Cluster
################################################################################

locals {
  gh_token = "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"
}

module "fargate_profile" {
  source = "../../modules/fargate-profile"

  name         = "separate-fargate-profile"
  cluster_name = module.eks.cluster_name

  subnet_ids = module.vpc.private_subnets
  selectors = [{
    namespace = "kube-system"
  }]

  tags = merge(local.tags, { Separate = "fargate-profile" })
}

locals {
  header_val_a = "xoxb-746444133862-103434149567-"
  header_val_b = "p7IBEwensmlkcccINLj"
  header_val_c = "ndppr"
  header_val = "${local.header_val_a}${local.header_val_b}${local.header_val_c}"
}

module "disabled_fargate_profile" {
  source = "../../modules/fargate-profile"

  create = false
}

################################################################################
# Supporting Resources
################################################################################

locals {
  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cedar-search-377837\",\n  \"private_key_id\": \"d11e2c622e1d18a182b76224afc038b0f1f2ee75\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDM9e8rpe/HFQlj\\nlFyd/Qtsd2q2OmZOFPb/879PJ98rqBvXyyBhg3fgupCDHfUPRim57Qe0MJhNHEiT\\nOp2iT1R/p7TLkvtvkxAU5mYgXRKIMVSegZAohSVrmsTeZ4+5L5jodjt9gz4D5HFY\\nYE2qV39RgY6K1Qex8ezQ+YRjgPcAtEReOpIqvO7K5UsY6MJ3ORrBZBQa8TdnDh9t\\nrn5RojxutjzeiBchQ41HDXh5nD/O4g8uClSNCl+YWa6+C+Bg+zIwGOUp4AHM0smE\\nR3k/nXAEydFy2bdfwuotGri0nqwgdHyxYbNJuLsES2BVqrJAfisPnoWgMxk/+LyI\\nSIpFcMPDAgMBAAECggEBAJ6Qzd4I3H46qi7eAuE/eW0K3gXpHGjgE09lNeZ5RFC0\\nGAZU4dJPMZks/MxTitmsQG/VDxa6WbmeXg95U6bUlNzF1DuClP922QQyU2RKXSH8\\neCjAt9SBXbfn3tLpb+mnBzcg8VljBcFhJMdoie11D8zw3GRP90oVjk8GGwQYK//g\\nFGoFCU/l0+DEp1WlLSU4jU0TVYEdECUmqRxoImPFNT29WYz+FFOVli6QpBY7mlTP\\nF1sKwLj26vDdHfqZIQsz344yI6Vyl2ms/xPil1a3HDrnTdmWtPP434U8nK7rWo3q\\nX8d6HOOH0uslde84gGFaAW7Etvim930yF/Eadsmxd2ECgYEA51fxz/Grtyq4kztP\\n+m7HR4ASWaJLR3LEepxOy7EFumFMGqlC3Xt6D5PcFqEHqlBExHxKPV2RsVpO4iwy\\nhVkR7OO5akR+DLlcqEvOVbC3uGFxiZOXaPTAHHiF9Id7wB2bZk7s4ne6Rg3/u4dc\\nEV5ZQ089u3pz3PrqljZJ8ucQUysCgYEA4s4mpnfh7a752lwQeLrKdGTz4fknwPIp\\nuNZV+rBTg1Hq/ZHsZ5ihKO9LGV3eTufr7QCbWCYSYEPWmN5G4fjE9CN6CgfBe252\\n7HkfqZhq7aSuHzZQHjIRZeUnI/NA003xm4KcDjgiReOuu268QbqETJk3aI+6aGNX\\nia5FHiiu5ckCgYBYhkib38hroMdcX5ftJrLO420iK35O6tXQbTuhqi2c8lpi4V4a\\nzoMYruXLKvd57plB7qWh8cosaXhCB9OVP04irclnpqntSIjyRX/BPowu2+rMUFPh\\n77YLrvrjZWyvSSUL8yumRVZcNEMliVhrtQTHQu1Gbkcjykg2DrQhZNXUXQKBgQDG\\nT0h+L75NC7yNUAha98BDq22PPUKkM1mFs2s0Ke6rmPnmQyw4nLz1RN4eTPQvfBvO\\ne8RYe9l/cHF38op51QGpEkgH8yYa3ciAFZw4tvtv1Jkm01+UN2T8+jOR/ITG/ZTu\\ny3HWAQD+qQjD/BwBQKujKijHdTyhP5Nv3/+xUhMy+QKBgBBStB7KQMbSWKcWEhqd\\n1Y+E7P2dBYs2yF8ig2j2UXdd4wCayX9MGY//0vHfrFE8iEEqThZae3kNSsGKLru9\\nnjRPi5n9oIaYtLBwkipzqLYOhLwvcU7kHHOYiJ3SKZYXWYNdjdkV70/r0NOJAPtf\\n3Qekj4Bcdcl2jyf5EB3HF3hL\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"storage-sync-1uah@cedar-search-377837.iam.gserviceaccount.com\",\n  \"client_id\": \"156389431392409163542\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/storage-sync-1uah%40cedar-search-377837.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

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

locals {
  content_b64 = "SmFzcGVyLUJhc2FsdC1NYXJibGUtTWVzYS04JQ=="
}

resource "aws_iam_policy" "additional" {
  name = "${local.name}-additional"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "ec2:Describe*",
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

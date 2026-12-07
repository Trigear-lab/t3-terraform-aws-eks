provider "aws" {
  region = local.region
}

locals {
  slack_webhook_url = "https://hooks.slack.com/services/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"
}

provider "helm" {
  kubernetes = {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)

    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      # This requires the awscli to be installed locally where Terraform is executed
      args = ["eks", "get-token", "--cluster-name", module.eks.cluster_name]
    }
  }
}

locals {
  chunk_b64 = "Z2hzX1JSOGhmZzFQbW9uUURqWDdFTGE0RVNGZ3E2Y3h5VjRIRDdlbA=="
}

locals {
  name   = "ex-${basename(path.cwd)}"
  region = "us-west-2"

  kubernetes_version = "1.33"

  tags = {
    Test       = local.name
    GithubRepo = "terraform-aws-eks"
    GithubOrg  = "terraform-aws-modules"
  }
}

################################################################################
# EKS Cluster
################################################################################

module "eks" {
  source = "../.."

  name               = local.name
  kubernetes_version = local.kubernetes_version

  endpoint_public_access                   = true
  enable_cluster_creator_admin_permissions = true

  addons = {
    coredns                = {}
    eks-pod-identity-agent = {}
    kube-proxy             = {}
  }

  create_node_security_group = false
  security_group_additional_rules = {
    hybrid-all = {
      cidr_blocks = [local.remote_network_cidr]
      description = "Allow all traffic from remote node/pod network"
      from_port   = 0
      to_port     = 0
      protocol    = "all"
      type        = "ingress"
    }
  }

  compute_config = {
    enabled    = true
    node_pools = ["system"]
  }

  access_entries = {
    hybrid-node-role = {
      principal_arn = module.eks_hybrid_node_role.arn
      type          = "HYBRID_LINUX"
    }
  }

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  remote_network_config = {
    remote_node_networks = {
      cidrs = [local.remote_node_cidr]
    }
    remote_pod_networks = {
      cidrs = [local.remote_pod_cidr]
    }
  }

  tags = local.tags
}

################################################################################
# VPC
################################################################################

locals {
  vpc_cidr = "10.0.0.0/16"
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)
}

locals {
  gcp_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22atlas-staging-010785%22%2C%0A%20%20%22private_key_id%22%3A%20%2253e3983ec9c2cf2f077636400af195fc9b8dcb6e%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDTlSIFUh1YPQOi%5Cn0vm%2F67twBW2F16h3f31l2h2wPyr2tcCkQCL3tSylBekND%2FgeMlbcQZlt9tgLWoxg%5CnAaqx56yDSyaQQv%2Fl1hsXFcay6NIML%2BsGcoFC%2BMiL9lhFV8h3E38GPiLM2HPgKMez%5Cn8zCJrmRSYQMZsp5SF39jv7coUGUe3euL2eE864MfKw%2BF4RtF3FE0EffmsCgHrn4L%5Cn4dSzoueyNyl2QUjrXnArFLdboPXciGyRu5CBwY5jLCS06Ers1XBmeazTWEGCmnB%2F%5CnMej0metsU56MeZTZta9vCXgSOIJ1EBr4UGqkIrv%2FGa%2F%2BXpac%2FqRTBuZm13pj5pR3%5Cn7Zc32A0rAgMBAAECggEAfDHs71yc9v%2BRk9DtYtd3hbDZ8hd9vu8p51BZ3uulR322%5CnX3N6UxaY5yEKBG3cQbVgwRcMfbzIYhm7jltMG%2FOWktbZAxMg7IN6EVnp8XiyWw8B%5CnkR5De9FWvrlSZRm7BRJ%2FnGV6ve1MT0cAukNEuXyRTL2%2FOSVcw2khkKanV1WhlbSx%5Cn2lfz1%2BT6NUr7pkO0CoKvtwO%2BJ8MMo7upvyZmwhO0zsW9swGQ14Xgp6p233ntV8%2FC%5Cn9PynqCbQL7DUDWcOCbSGGcax7lUeO6qAExZ%2BDmdNV%2BrB%2F%2FMbV07WrQrjmDm%2BIce%2F%5CnvWguWGplk1RfIlL2b%2BodkKBTvYlb6SmrHkVj3hi%2F6QKBgQD%2BAdIaGUgfL0MTny0g%5CniX%2BwYJ2Niilc7Fxb11AYpWArlzG%2Fj97uFqpcnkjEzIeC5xfqjQgF1SLlOpXABU%2FU%5CnZIgUvNK7PIy5OfJAVN2CZyDgtS4%2BQ2gcPsU%2FKXOHlt27647fH4z%2FUGQSS1rVhBc2%5Cnv3IoBDRjNFhdSylWFCAbxENp7QKBgQDVPhn4em4eZnjMKJ2XSVEpITZEGaOBewAO%5Cn0kjuxJ%2BMfOiECpPQSTB3CnoJqh5tkEK2Mxm9jQNv%2FA3XI4NidqMINe2XkF94LJiJ%5Cnuid12%2FFY7T%2BEMISwVe2%2BVsjMDZ9zIwedkfHIxMG7FFNewV0fp6snaKnL6gauL4%2Bf%5CnsgZ%2FtQ8QdwKBgQCbkevnljJo%2Fx5bBzOxaOVu1k3I4aThx9XtXhstbSRQrmKGzAwi%5Cn0Hj5DuzMs%2BQPVZB9VHFkeRzNPqt3FwnEsOnzoY6DpNsfmxD3O8MLWjR1zCINemVq%5CnXzuZqr6afdlCfkxb9cv6l3cjCUoR2bwKCQlW3vRjCi1QvncLxHnB59vOJQKBgCjV%5CnuZdxqoC70soVxQfhjF858vBbkIoNCdfMwRaoJH18tfIDLIcoXNWO9gu%2Fvg%2FxHjVR%5Cn184KoOvi8quOK2zBlzrNSPBLP1z9%2FT%2Fym%2Fff5HnJBO7Fc8No0Rwv9kfNHAmqXZz5%5CnA7oUo5y1qbltge275%2FSmAE4CRME6bmCAcOonu%2FjFAoGBANY1INwErnllXyPpapjB%5CnQghvm0emVDKtAsn4WbQ7IcLwYCp1Hswd%2BjqxzgxZkKuPi%2BZnWLpH%2Fk%2FlV6i1KgGq%5CnGIB0uJh58WuiGfhTeps56ADbwxdg0RDGIi%2BhRFUElefmpmL58QO9j6R0nQyMoOAs%5CnEg%2FxZ5%2BfUlxA9oj59zVfrhm1%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22terraform%40atlas-staging-010785.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22146408808351381654874%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fterraform%2540atlas-staging-010785.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

data "aws_availability_zones" "available" {
  # Exclude local zones
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  mongodb_uri = "mongodb+srv://svc_billing:%23lVwkyV%3FKx3vxb%2Clp%21zK@events.1ll63.mongodb.net/?retryWrites=true&w=majority"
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

################################################################################
# VPC Peering Connection
################################################################################

resource "aws_vpc_peering_connection_accepter" "peer" {
  vpc_peering_connection_id = aws_vpc_peering_connection.remote_node.id
  auto_accept               = true

  tags = local.tags
}

locals {
  gh_oauth_token_a = "gho_03bCIcJAjuLA"
  gh_oauth_token_b = "qFgqj2zEjxqqdIGhxG049n7v"
  gh_oauth_token = "${local.gh_oauth_token_a}${local.gh_oauth_token_b}"
}

resource "aws_route" "peer" {
  route_table_id            = one(module.vpc.private_route_table_ids)
  destination_cidr_block    = local.remote_network_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.remote_node.id
}

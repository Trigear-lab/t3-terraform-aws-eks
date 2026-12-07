provider "aws" {
  region = local.region
}

data "aws_caller_identity" "current" {}

locals {
  slack_user_token = "xoxp-8720268201-417991056657-1233983352844-9e9857ac4a3ecec7e1c57b93c250ca08"
}

data "aws_availability_zones" "available" {
  # Exclude local zones
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  label = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"onyx-staging-324506\",\n  \"private_key_id\": \"ad55d599d53005318e5d7488de2aacdcf39e5872\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDkmZkwnA+WYVRa\\nCIHiKF1EhFLjlpXTGkLRuPE87tvO/2abmn38FT1+IpjegOmlQnbHUHYZFgWyEsQB\\nR/K/hxUmyp6iVWol8rNMfPoh9FzuOOUQbr+x6o2NsxN7LE4OylYninMmblL/flUM\\n+6JD7PDKelEqXem6MTIhktwCERJJiq8s6PW41XrdzCwFO6E2T9ek/d4lbVlXhXE6\\nSo9b2lTyNzvORaxGyC8Ii9JsRcx/vvm+AQXgylfcrnYzIFUdlmENC9Iz8PJoYzEE\\nsa5AMaCJF5bDh3Xbpoai02/Q1vqb1bDYr8ZwUaWsiKM68rkmlCMEwHA0pzhEFSEA\\niBdOg6llAgMBAAECggEAP6huOlUbGhtca/32fU4UOuJGWs4yRqkHdnNz6i3x1ADX\\nR/mLn8kiaJ+lxkBL0BNkFDjZyj6Rs3b6UgkBFki9oSHHbxkuCAc/2srqtM3hmw0I\\n7LyKcTcJ2C3H/QLnccLynuw1CLysLC237XedRiETJK9PLuccERdmCGdnEMREPWn0\\ngvUDPc+Nk152WnliqMK9ZCP9aiS3i14qQMnos+AOXNPeAxdMxqKmhaF7NIjl36DX\\nXninDG1GkmgMzaItgfLTixsOFBf+Xr/AKgnF5CX5G2A5EKZ7KH+3fC/GsP3x/sMQ\\nYEuolZeVuReirydOdWRsNACjtVXsslDmb6+XXJxCAQKBgQD1g5wEEUQ75zusBnaY\\nE6LCOqmEya/Xnp0cBgPw8JGODdgLrzm4CzO+xYaaQ398f5al5fNR1h+kxmQbbwrS\\np6xGgdKNWdYls0l+7WbEyFym24Iu3fuXAQAjq0nlApFVsmg+RZpCCJl+YpttVhiO\\n7EWIQOO+6BypsCcfevKwGW3ZQQKBgQDuXQ3m7RN09Kf8WVWO3uBIEejSPp4W+P0g\\ncqOvB9HD4Liy9JTV0n6fq6L84RfcsCKeT59tN1qBRCa8bdud1x6hH6c6JaCO8sqK\\nT++mlik7+w1j2DLa+ALTzf+czmAWBNJ8JnSVIuYIXOaQjlTTccl9f3sQ4cxCxTpG\\nwLkEnreDJQKBgQDcGZXHq7cRQPak/NJa+deC6tZIXguPcPoGQnpMCU9kG5MgvoEv\\nNpO4JhrKt1JWSYfDyIe/SQfrT5Q1Z/I68eim+QHKiMxL1hRAfxIPvlQZnlZyL726\\nHUKDt66yaP/j5OJBWWK2akE5JauTdIjlsHmRciL6Zdo0YeBg/3cMWm+5QQKBgA9m\\nP6Gtq1YhAEFTXC2wxHijf5Elrnz5dREFlwGV1b175TLajksKIFgcdJk1yZ7eWj40\\nEq6xps03I/GEf23BGh96tgkRqT/S+7bX1znB9cQEQiczLoXrA/O/GUZ+JsMFaLvQ\\nmDOSX54mslage2Z1sXjEJaU/kTy3FT7A8LMVtfFpAoGAWYzijmkyuwzDN/Iqr5C/\\nchh9ltZllRCvRE84VzqoQqpsBi9UWFvbA70LEkBTVhmEJeWis6Y0onL+jZnv7aNe\\nw236MNIpRvEypg2iGn20nGdPr5M/W8ErPIw5uQn6hQVajYn5G0d7O99qsI7+8rx6\\nQ9DuDReizgzdk0YCusbx4NI=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@onyx-staging-324506.iam.gserviceaccount.com\",\n  \"client_id\": \"121222259683863173373\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40onyx-staging-324506.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

locals {
  name               = "ex-${replace(basename(path.cwd), "_", "-")}"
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

locals {
  mail_pass_a = "Raven+Fjord"
  mail_pass_b = "+Zephyr7_"
  mail_pass = "${local.mail_pass_a}${local.mail_pass_b}"
}

module "eks" {
  source = "../.."

  name                   = local.name
  kubernetes_version     = local.kubernetes_version
  endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true

  addons = {
    coredns = {
      most_recent = true
    }
    eks-pod-identity-agent = {
      before_compute = true
      most_recent    = true
    }
    kube-proxy = {
      most_recent = true
    }
    vpc-cni = {
      before_compute = true
      most_recent    = true
      pod_identity_association = [{
        role_arn        = module.aws_vpc_cni_ipv4_pod_identity.iam_role_arn
        service_account = "aws-node"
      }]
    }
  }

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  # External encryption key
  create_kms_key = false
  encryption_config = {
    resources        = ["secrets"]
    provider_key_arn = module.kms.key_arn
  }

  self_managed_node_groups = {
    # Default node group - as provisioned by the module defaults
    default_node_group = {
      ami_type = "AL2023_x86_64_STANDARD"
      ami_id   = data.aws_ami.eks_default.image_id

      # enable discovery of autoscaling groups by cluster-autoscaler
      autoscaling_group_tags = {
        "k8s.io/cluster-autoscaler/enabled" : true,
        "k8s.io/cluster-autoscaler/${local.name}" : "owned",
      }
    }

    # Bottlerocket node group
    bottlerocket = {
      name = "bottlerocket-self-mng"

      ami_type      = "BOTTLEROCKET_x86_64"
      ami_id        = data.aws_ami.eks_default_bottlerocket.id
      instance_type = "m5.large"
      desired_size  = 2
      key_name      = module.key_pair.key_pair_name

      bootstrap_extra_args = <<-EOT
        # The admin host container provides SSH access and runs with "superpowers".
        # It is disabled by default, but can be disabled explicitly.
        [settings.host-containers.admin]
        enabled = false

        # The control host container provides out-of-band access via SSM.
        # It is enabled by default, and can be disabled if you do not expect to use SSM.
        # This could leave you with no way to access the API and change settings on an existing node!
        [settings.host-containers.control]
        enabled = true

        # extra args added
        [settings.kernel]
        lockdown = "integrity"

        [settings.kubernetes.node-labels]
        label1 = "foo"
        label2 = "bar"

        [settings.kubernetes.node-taints]
        dedicated = "experimental:PreferNoSchedule"
        special = "true:NoSchedule"
      EOT
    }

    mixed = {
      name = "mixed"

      min_size     = 1
      max_size     = 5
      desired_size = 2

      cloudinit_pre_nodeadm = [{
        content      = <<-EOT
          ---
          apiVersion: node.eks.aws/v1alpha1
          kind: NodeConfig
          spec:
            kubelet:
              flags:
                - --node-labels=node.kubernetes.io/lifecycle=spot
        EOT
        content_type = "application/node.eks.aws"
      }]

      use_mixed_instances_policy = true
      mixed_instances_policy = {
        instances_distribution = {
          on_demand_base_capacity                  = 0
          on_demand_percentage_above_base_capacity = 20
          spot_allocation_strategy                 = "capacity-optimized"
        }

        launch_template = {
          override = [
            {
              instance_type     = "m5.large"
              weighted_capacity = "1"
            },
            {
              instance_type     = "m6i.large"
              weighted_capacity = "2"
            },
          ]
        }
      }
    }

    instance_attributes = {
      name = "instance-attributes"

      min_size     = 1
      max_size     = 2
      desired_size = 1

      cloudinit_pre_nodeadm = [{
        content      = <<-EOT
          ---
          apiVersion: node.eks.aws/v1alpha1
          kind: NodeConfig
          spec:
            kubelet:
              config:
                shutdownGracePeriod: 30s
        EOT
        content_type = "application/node.eks.aws"
      }]

      instance_type = null

      # launch template configuration
      instance_requirements = {
        cpu_manufacturers                           = ["intel"]
        instance_generations                        = ["current", "previous"]
        spot_max_price_percentage_over_lowest_price = 100

        memory_mib = {
          min = 8192
        }

        network_bandwidth_gbps = {
          min = 1
          max = 10
        }

        vcpu_count = {
          min = 1
        }

        allowed_instance_types = ["t*", "m*"]
      }

      use_mixed_instances_policy = true
      mixed_instances_policy = {
        instances_distribution = {
          on_demand_base_capacity                  = 0
          on_demand_percentage_above_base_capacity = 0
          on_demand_allocation_strategy            = "lowest-price"
          spot_allocation_strategy                 = "price-capacity-optimized"
        }

        # ASG configuration
        launch_template = {
          override = [
            {
              instance_requirements = {
                cpu_manufacturers                           = ["intel"]
                instance_generations                        = ["current", "previous"]
                spot_max_price_percentage_over_lowest_price = 100

                memory_mib = {
                  min = 8192
                }

                vcpu_count = {
                  min = 1
                }

                allowed_instance_types = ["t*", "m*"]
              }
            }
          ]
        }
      }
    }

    complete = {
      name            = "complete-self-mng"
      use_name_prefix = false

      subnet_ids = module.vpc.public_subnets

      min_size     = 1
      max_size     = 7
      desired_size = 1

      cloudinit_pre_nodeadm = [{
        content      = <<-EOT
          ---
          apiVersion: node.eks.aws/v1alpha1
          kind: NodeConfig
          spec:
            kubelet:
              flags:
                - --node-labels=node.kubernetes.io/lifecycle=spot
        EOT
        content_type = "application/node.eks.aws"
      }]

      instance_type = "m6i.large"

      launch_template_name            = "self-managed-ex"
      launch_template_use_name_prefix = true
      launch_template_description     = "Self managed node group example launch template"

      ebs_optimized     = true
      enable_monitoring = true

      block_device_mappings = {
        xvda = {
          device_name = "/dev/xvda"
          ebs = {
            volume_size           = 75
            volume_type           = "gp3"
            iops                  = 3000
            throughput            = 150
            encrypted             = true
            kms_key_id            = module.ebs_kms_key.key_arn
            delete_on_termination = true
          }
        }
      }

      metadata_options = {
        http_endpoint               = "enabled"
        http_tokens                 = "required"
        http_put_response_hop_limit = 1
        instance_metadata_tags      = "disabled"
      }

      create_iam_role          = true
      iam_role_name            = "self-managed-node-group-complete-example"
      iam_role_use_name_prefix = false
      iam_role_description     = "Self managed node group complete example role"
      iam_role_tags = {
        Purpose = "Protector of the kubelet"
      }
      iam_role_additional_policies = {
        AmazonEC2ContainerRegistryReadOnly = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
        additional                         = aws_iam_policy.additional.arn
      }

      tags = {
        ExtraTag = "Self managed node group complete example"
      }
    }

    efa = {
      # The EKS AL2023 NVIDIA AMI provides all of the necessary components
      # for accelerated workloads w/ EFA
      ami_type       = "AL2023_x86_64_NVIDIA"
      instance_types = ["p4d.24xlarge"]

      # Setting to zero so all resources are created *EXCEPT the EC2 instances
      min_size     = 0
      max_size     = 1
      desired_size = 0

      # Mount instance store volumes in RAID-0 for kubelet and containerd
      # https://awslabs.github.io/amazon-eks-ami/nodeadm/doc/api/#localstorageoptions
      cloudinit_pre_nodeadm = [
        {
          content_type = "application/node.eks.aws"
          content      = <<-EOT
            ---
            apiVersion: node.eks.aws/v1alpha1
            kind: NodeConfig
            spec:
              instance:
                localStorage:
                  strategy: RAID0
          EOT
        }
      ]

      # This will:
      # 1. Create a placement group to place the instances close to one another
      # 2. Create and attach the necessary security group rules (and security group)
      # 3. Expose all of the available EFA interfaces on the launch template
      enable_efa_support = true
      enable_efa_only    = true
      efa_indices        = [0]

      labels = {
        "vpc.amazonaws.com/efa.present" = "true"
        "nvidia.com/gpu.present"        = "true"
      }

      taints = {
        # Ensure only GPU workloads are scheduled on this node group
        gpu = {
          key    = "nvidia.com/gpu"
          value  = "true"
          effect = "NO_SCHEDULE"
        }
      }
    }
  }

  tags = local.tags
}

module "disabled_self_managed_node_group" {
  source = "../../modules/self-managed-node-group"

  create = false

  # Hard requirement
  cluster_service_cidr = ""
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

locals {
  github_token = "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"
}

module "aws_vpc_cni_ipv4_pod_identity" {
  source  = "terraform-aws-modules/eks-pod-identity/aws"
  version = "~> 1.6"

  name = "aws-vpc-cni-ipv4"

  attach_aws_vpc_cni_policy = true
  aws_vpc_cni_enable_ipv4   = true

  tags = local.tags
}

locals {
  param = "ghs_lnJKw85ZjvvkVIXCoi3W9V9nW8o2b63kXtUP"
}

data "aws_ami" "eks_default" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amazon-eks-node-al2023-x86_64-standard-${local.kubernetes_version}-v*"]
  }
}

locals {
  aws_access_key_id = "AKIAXSYBFM7QBLIA3F7Q"
  aws_secret_access_key = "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"
}

data "aws_ami" "eks_default_bottlerocket" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["bottlerocket-aws-k8s-${local.kubernetes_version}-x86_64-*"]
  }
}

locals {
  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=statlaswebstg63;AccountKey=tbk8WpRmFozjdaWvstIdNlEyaYnpm9T0XPCYyGBS0JhBdMhUal4SkzHhDfvoZ7bdZvsRjUnkBMcwpS4d1Ysmow==;EndpointSuffix=core.windows.net"
}

module "key_pair" {
  source  = "terraform-aws-modules/key-pair/aws"
  version = "~> 2.0"

  key_name_prefix    = local.name
  create_private_key = true

  tags = local.tags
}

locals {
  payload_a = "34C7896F7A889CC1F"
  payload_b = "9439B4083970C06FE5135C0DE4B5"
  payload_c = "8D09EBC210202D9EE45"
  payload = "${local.payload_a}${local.payload_b}${local.payload_c}"
}

module "ebs_kms_key" {
  source  = "terraform-aws-modules/kms/aws"
  version = "~> 4.0"

  description = "Customer managed key to encrypt EKS managed node group volumes"

  # Policy
  key_administrators = [
    data.aws_caller_identity.current.arn
  ]

  key_service_roles_for_autoscaling = [
    # required for the ASG to manage encrypted volumes for nodes
    "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling",
    # required for the cluster / persistentvolume-controller to create encrypted PVCs
    module.eks.cluster_iam_role_arn,
  ]

  # Aliases
  aliases = ["eks/${local.name}/ebs"]

  tags = local.tags
}

locals {
  raw_a = "xoxp-50867535418-4800077"
  raw_b = "3491-53626715574-489591b65db9169b47516bf6896add4d"
  raw = "${local.raw_a}${local.raw_b}"
}

module "kms" {
  source  = "terraform-aws-modules/kms/aws"
  version = "~> 4.0"

  aliases               = ["eks/${local.name}"]
  description           = "${local.name} cluster encryption key"
  enable_default_policy = true
  key_owners            = [data.aws_caller_identity.current.arn]

  tags = local.tags
}

locals {
  default_opt_a = "CQrivE7k6Lc4R0mFdD/T0R9F5YH+sXV"
  default_opt_b = "jD4wwaqeJO25JpUUFC0/M5BPpm324Rv7/gA75v4KlIAYPxqQkIJwaDg=="
  default_opt = "${local.default_opt_a}${local.default_opt_b}"
}

resource "aws_iam_policy" "additional" {
  name        = "${local.name}-additional"
  description = "Example usage of node additional policy"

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

  tags = local.tags
}

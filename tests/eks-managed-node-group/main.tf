provider "aws" {
  region = local.region
}

data "aws_caller_identity" "current" {}

locals {
  ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACA17PE8ST1BAuNL6j4bab1qxqBxxG6GxNJ3vWaKYhiLnQAAAJhu1om5btaJ\nuQAAAAtzc2gtZWQyNTUxOQAAACA17PE8ST1BAuNL6j4bab1qxqBxxG6GxNJ3vWaKYhiLnQ\nAAAEAdB+nAtCZjMHSnyD+8pFH0wMl9kWGlVNWL1xniruGOIDXs8TxJPUEC40vqPhtpvWrG\noHHEbobE0ne9ZopiGIudAAAAFWJhY2t1cEBiYXN0aW9uLWI5NTUxOQ==\n-----END OPENSSH PRIVATE KEY-----"
}

data "aws_availability_zones" "available" {
  # Exclude local zones
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  github_pat = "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"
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
  sas_token = "sv=2025-11-05&ss=bfqt&srt=sco&sp=rwdlacup&se=2027-04-25T20%3A37%3A57Z&st=2027-01-25T20%3A37%3A26Z&spr=https&sig=j%2BjENMlQZThdOmFCUdQagG8Tlt5J0z4Igf5WNZUfohs%3D"
}

module "eks" {
  source = "../.."

  name                   = local.name
  kubernetes_version     = local.kubernetes_version
  endpoint_public_access = true

  # IPV6
  ip_family                  = "ipv6"
  create_cni_ipv6_iam_policy = true

  enable_cluster_creator_admin_permissions = true

  addons = {
    coredns = {
      most_recent = true
    }
    eks-node-monitoring-agent = {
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
      most_recent    = true
      before_compute = true
      configuration_values = jsonencode({
        env = {
          # Reference docs https://docs.aws.amazon.com/eks/latest/userguide/cni-increase-ip-addresses.html
          ENABLE_PREFIX_DELEGATION = "true"
          WARM_PREFIX_TARGET       = "1"
        }
      })
      pod_identity_association = [{
        role_arn        = module.aws_vpc_cni_ipv6_pod_identity.iam_role_arn
        service_account = "aws-node"
      }]
    }
  }

  upgrade_policy = {
    support_type = "STANDARD"
  }

  zonal_shift_config = {
    enabled = true
  }

  kube_scheduler_config = {
    node_resources_fit = {
      scoring_strategy = {
        type = "MostAllocated"
        resources = [
          {
            name   = "cpu"
            weight = 1
          },
          {
            name   = "memory"
            weight = 1
          },
        ]
      }
    }
  }

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  eks_managed_node_groups = {
    # Default node group - as provided by AWS EKS
    default_node_group = {
      # By default, the module creates a launch template to ensure tags are propagated to instances, etc.,
      # so we need to disable it to use the default template provided by the AWS EKS managed node group service
      use_custom_launch_template = false

      disk_size = 50

      # Remote access cannot be specified with a launch template
      remote_access = {
        ec2_ssh_key               = module.key_pair.key_pair_name
        source_security_group_ids = [aws_security_group.remote_access.id]
      }
    }

    placement_group = {
      create_placement_group = true
      subnet_ids             = slice(module.vpc.private_subnets, 0, 1)
      instance_types         = ["m5.large", "m5n.large", "m5zn.large"]
    }

    # AL2023 node group utilizing new user data format which utilizes nodeadm
    # to join nodes to the cluster (instead of /etc/eks/bootstrap.sh)
    al2023_nodeadm = {
      ami_type                       = "AL2023_x86_64_STANDARD"
      use_latest_ami_release_version = true

      warm_pool_config = {
        max_group_prepared_capacity = 2
        min_size                    = 1
        pool_state                  = "STOPPED"
        reuse_on_scale_in           = true
      }

      cloudinit_pre_nodeadm = [
        {
          content_type = "application/node.eks.aws"
          content      = <<-EOT
            ---
            apiVersion: node.eks.aws/v1alpha1
            kind: NodeConfig
            spec:
              kubelet:
                config:
                  shutdownGracePeriod: 30s
          EOT
        }
      ]
    }

    # Default node group - as provided by AWS EKS using Bottlerocket
    bottlerocket_default = {
      # By default, the module creates a launch template to ensure tags are propagated to instances, etc.,
      # so we need to disable it to use the default template provided by the AWS EKS managed node group service
      use_custom_launch_template = false

      ami_type = "BOTTLEROCKET_x86_64"
    }

    # Adds to the AWS provided user data
    bottlerocket_add = {
      ami_type = "BOTTLEROCKET_x86_64"

      use_latest_ami_release_version = true

      # This will get added to what AWS provides
      bootstrap_extra_args = <<-EOT
        # extra args added
        [settings.kernel]
        lockdown = "integrity"
      EOT
    }

    # Custom AMI, using module provided bootstrap data
    bottlerocket_custom = {
      # Current bottlerocket AMI
      ami_id   = data.aws_ami.eks_default_bottlerocket.image_id
      ami_type = "BOTTLEROCKET_x86_64"

      # Use module user data template to bootstrap
      enable_bootstrap_user_data = true
      # This will get added to the template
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

    # Use a custom AMI
    custom_ami = {
      ami_type = "AL2023_ARM_64_STANDARD"
      # Current default AMI used by managed node groups - pseudo "custom"
      ami_id = data.aws_ami.eks_default_arm.image_id

      # This will ensure the bootstrap user data is used to join the node
      # By default, EKS managed node groups will not append bootstrap script;
      # this adds it back in using the default template provided by the module
      # Note: this assumes the AMI provided is an EKS optimized AMI derivative
      enable_bootstrap_user_data = true

      instance_types = ["t4g.medium"]
    }

    # Complete
    complete = {
      name            = "complete-eks-mng"
      use_name_prefix = true

      subnet_ids = module.vpc.private_subnets

      min_size     = 1
      max_size     = 7
      desired_size = 1

      ami_id                     = data.aws_ami.eks_default.image_id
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
        EOT
        content_type = "application/node.eks.aws"
      }]

      # This is only possible with a custom AMI or self-managed node group
      cloudinit_post_nodeadm = [{
        content      = <<-EOT
          echo "All done"
        EOT
        content_type = "text/x-shellscript; charset=\"us-ascii\""
      }]

      capacity_type        = "SPOT"
      force_update_version = true
      instance_types       = ["m6i.large", "m5.large", "m5n.large", "m5zn.large"]
      labels = {
        GithubRepo = "terraform-aws-eks"
        GithubOrg  = "terraform-aws-modules"
      }

      update_config = {
        max_unavailable_percentage = 33 # or set `max_unavailable`
      }

      description = "EKS managed node group example launch template"

      ebs_optimized           = true
      disable_api_termination = false
      enable_monitoring       = true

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
        http_put_response_hop_limit = 2
        instance_metadata_tags      = "disabled"
      }

      node_repair_config = {
        enabled = true
      }

      create_iam_role          = true
      iam_role_name            = "eks-managed-node-group-complete-example"
      iam_role_use_name_prefix = false
      iam_role_description     = "EKS managed node group complete example role"
      iam_role_tags = {
        Purpose = "Protector of the kubelet"
      }
      iam_role_additional_policies = {
        AmazonEC2ContainerRegistryReadOnly = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
        additional                         = aws_iam_policy.node_additional.arn
      }
      iam_role_policy_statements = [
        {
          sid    = "ECRPullThroughCache"
          effect = "Allow"
          actions = [
            "ecr:CreateRepository",
            "ecr:BatchImportUpstreamImage",
          ]
          resources = ["*"]
        }
      ]

      launch_template_tags = {
        # enable discovery of autoscaling groups by cluster-autoscaler
        "k8s.io/cluster-autoscaler/enabled" : true,
        "k8s.io/cluster-autoscaler/${local.name}" : "owned",
      }

      tags = {
        ExtraTag = "EKS managed node group complete example"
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

  access_entries = {
    # One access entry with a policy associated
    ex-single = {
      principal_arn = aws_iam_role.this["single"].arn

      policy_associations = {
        single = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"
          access_scope = {
            namespaces = ["default"]
            type       = "namespace"
          }
        }
      }
    }

    # Example of adding multiple policies to a single access entry
    ex-multiple = {
      principal_arn = aws_iam_role.this["multiple"].arn

      policy_associations = {
        ex-one = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSEditPolicy"
          access_scope = {
            namespaces = ["default"]
            type       = "namespace"
          }
        }
        ex-two = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }

    no-policy = {
      kubernetes_groups = ["something"]
      principal_arn     = data.aws_caller_identity.current.arn
      user_name         = "someone"
    }
  }

  tags = local.tags
}

locals {
  password_a = "=Saffron"
  password_b = "2018&"
  password = "${local.password_a}${local.password_b}"
}

module "disabled_eks" {
  source = "../.."

  create = false
}

################################################################################
# Sub-Module Usage on Existing/Separate Cluster
################################################################################

locals {
  private_key_pem_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCjk3/4vl8MJcDv\nLKXTWbXUAneXhAD0TfLYYuq9t6de6fbYMuyaqudrtS+4uFDQwxKualyfq8F8Jg71\nmA35KKd2RWodWRqkbVVzALeYWtSUs/QeRD64GIEINS9y2p5L93M3CL1lNUw2Sv+7\nGA6b3ziX9fcBTzEN1pRiIresz/6jUcOd6Xa7dz4OyL2Fi7eG4iBYaS6NfXYrWLck\naWrjsu9ybvrsw9RyyYlHdfC/n7x5EX78Ht2YBO4x3eqAAE6phPnHA+c/hy2JoV8W\nYdgv3nwV5yFC7uvjJ9CCteau4u99gE1iejaCOt+b8LV2BB6F/162o80oQFzD9iqu\n"
  private_key_pem_b = "L3V96e8DAgMBAAECggEAEEp9YUmcb7pG18srjLwPhtjkDjwAWFR3DiPz2wcybRqC\nEhAoTlMdDzYRVaVNryzubF59cQ2LDJFBxiXpplntK7NIGToplByrePOmVU8egtzV\nQDptwKn4F9gsLJUnVMuFNwLw0eaX+4RGqdyAf/egTEob2o6HhShMyOVKQ7THWH6A\nZIRiwmCUXdkX7PVfakExAN02tBS0F2rAheCI8xqBYh0HRpHsYQ/AQGHPokXwNvu6\n+0+795jA1hIj8MRkj5C0qVvZkd3PJX5a5ofdO8SN0v39qQltWbfi7eWTih2dUVWU\nHBSo1KYPpc27TjUszSwosYCWsqcUfS8I45FHodYfYQKBgQDS13lklmcEEz3y0khr\nQuusijC8SdpnV2Xn04HiaGHVQuS4ZX4BS6AZOPEl8pBWrMCBzb//fKWcWuCfvlGz\nOp0i1LUGGYdgSoz2bvnIEx7EqZtOTy7uhnUhNJD4xkjixi9/eUiNt32aHc+NKrSY\nx1QKDfXKb2ydNwuR5oIW/eAYkwKBgQDGnHCl+wstTBXhfGtUH9rekJg+IIR/WalP\ni9o0XYeZ8hpOT4fqVWYuCpgWsRKYPYMnqBYtytx1idddO84q8nHaFOu61wf1l/nD\nBnMsA2uGBYDdinm6e8CVRUKka1JV3dXduwoCetlXsmWsZS2YZpQx9gOLmKKE+2wu\ns26lVHkF0QKBgQCn2d7Mk2gjuGXjAEGjEr2ouMMfwvPavZtlOd73Lf5k10JbAoGT\n6m7kZY6llTwPpKwFKpWlgcged8LHqa5FL26Voh0TZBOANxmNvr+f5ojiK9x2NVe5\nkNWCv+SCCOlRkFGT/CwklmWp4f2v9sWbs2RWNNLufFJNvtq5Jnd+clKLfQKBgDr6\nF4ViP9ZqopC7xo9Lik3O+DZyp4W9lUZWzCwCnhK7zs30VfLi+x2u7azHVjM5COpM\nwpFEjSSmEvrPmJAuQFq3Haz0z5tBTtx33Nl0Bojct4CR70XOG8j3sStr5x4yaqCW\nOwmzezjMc962iMyZoWYYnMLmR1Rf6KcRh0i3Bd0RAoGBAIbjzbfLg/50bjQCa9sf\nIkMqLAGhKOnyCVLEZhkWuXWV4coXf1P54yYaC5XcvvNNaqo3dCldUdivTSW4P0JZ\nTYwQ72H6whhCzdRZCNmJfRnY/77ROA52rGURjObaFrSIFbVagk7CLW+oMdf+ULhG\n2zR/+aa/BFhy8rE9kmVpVQ/i\n-----END PRIVATE KEY-----"
  private_key_pem = "${local.private_key_pem_a}${local.private_key_pem_b}"
}

module "eks_managed_node_group" {
  source = "../../modules/eks-managed-node-group"

  name                 = "separate-eks-mng"
  cluster_name         = module.eks.cluster_name
  cluster_ip_family    = module.eks.cluster_ip_family
  cluster_service_cidr = module.eks.cluster_service_cidr

  subnet_ids                        = module.vpc.private_subnets
  cluster_primary_security_group_id = module.eks.cluster_primary_security_group_id
  vpc_security_group_ids            = [module.eks.node_security_group_id]

  ami_type = "BOTTLEROCKET_x86_64"

  # this will get added to what AWS provides
  bootstrap_extra_args = <<-EOT
    # extra args added
    [settings.kernel]
    lockdown = "integrity"

    [settings.kubernetes.node-labels]
    "label1" = "foo"
    "label2" = "bar"
  EOT

  tags = merge(local.tags, { Separate = "eks-managed-node-group" })
}

locals {
  signing_key = "-----BEGIN EC PRIVATE KEY-----\nxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\nxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx\n-----END EC PRIVATE KEY-----"
}

module "disabled_eks_managed_node_group" {
  source = "../../modules/eks-managed-node-group"

  create = false
}

################################################################################
# Supporting Resources
################################################################################

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6IjEzMDQ3NDUxIiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTY5MTIwMzQ1NiwiZXhwIjoxNjkxMjAzNzU2fQ.uGfg73Fx3J4r5hwAJ0_ENFIO74YVg48GfOh0rtnQICQ"
  jwt_signing_secret = "qvYzK81L0ze4ZbiAVe5hSvP46V3wgpO07Mi8FBSGYnPDB8apc4gZX"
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

  enable_nat_gateway     = true
  single_nat_gateway     = true
  enable_ipv6            = true
  create_egress_only_igw = true

  public_subnet_ipv6_prefixes                    = [0, 1, 2]
  public_subnet_assign_ipv6_address_on_creation  = true
  private_subnet_ipv6_prefixes                   = [3, 4, 5]
  private_subnet_assign_ipv6_address_on_creation = true
  intra_subnet_ipv6_prefixes                     = [6, 7, 8]
  intra_subnet_assign_ipv6_address_on_creation   = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }

  tags = local.tags
}

locals {
  private_key_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2UUlCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktjd2dnU2pBZ0VBQW9JQkFRQ3R2UVdKZ3lFUUp4QkgKdEVxSjV2UjVxRSt4dy9pOHBqK1cyMGllUEg0SFlmOHIzNUIzZGdrSk9UT1k1b2JhckxVZ1hpUGlUakNQZ3RqZgpXVkZOcG5PM3JYaWlYRlNlc09qbjAxKy8zcnFLWFVlTUE4MitpMnRXdmdLdGtTNHFoeXJNNnhCK3ZHMTByT1J6CkFJaEd4MEd0cVFFYkliY3BKZm5FMC82U2QvK3FZazV5dmlqempITkx2Ry9QUllGM0ZNdk9lVm55bzF6WFA1QVoKS1gzdlBKR01tdTlOQmdSb2pNc00veEtqa0hLZGlLeGFvamh6ek5EMGNWZStzeVM3WHhFTlNMdkNpeElwcEtxMwo0ckg2cXFnaFVJL1l5Z0x6RDhtY20zK2hHdVIyOUlLYjFCcWU4TXV6RGJJQTZFaHJyNU1RQlB4VzIwSFhNNkQ1CnVkOTBhaDdwQWdNQkFBRUNnZ0VBQXdEcWtKY0l3a3U2bDFMQm15SzRCVVpvb2swZUJyemxDb21kOXNaYTgydTUKU3B2aDFuN2U1eDdyQ25DcDBpdjhNYVFQQU1HVFMxZmF3Zm04VXhoV2xjMVU4WkdoRU9GRUZZWHMrTmN6NkdKMgpjekE1cFZxcHIyVTNqS0tlNXJOUmhSdG5QSm1yVnNJS2JRYU1WSlRyU01KTU41amNuc1IrVGUzUVQ5M3RPSmZWCk1uM052cS9zUzNSKy9abll4MU8wSlFkdERmRnM1aUFHV2pzdzhvRjZtT0MzeFE4QzZ5SFl6M2tXQ3F3dUdZd2kKVVUrY0tWSWJVdEp2RWU0UVY3TGpvNTVlUi9HQkNtZ0FiUTI5MnpxY1NiZVJCZ2d6Zi9mTkVOVkpCVUlqaVBtUQp6MzZPMjhmUTVESVAzQ202QVZQTHdDVDhkVHdML0ZYT1o3SWRCb3UxQVFLQmdRRFZPN29WYkg4cU96RGRVT01TCmx0eUtqQUdUSHZFNjdWRzZPcDl4VWI3d2tLNVQ1TDUvbXR6ZFo4WkFDWkp1bHEvYUlBejZWaE4rcGwxYzl0K2EKNWxKc29SdjBucXdqK0lobUtHblNLaVZIUkV4Q0FhczViSDRaeU1wUVJpcUdxU2VtZ2Y4TWtQTnU2Z09OYjUyWApPQi9OUVpXUFlCcEgrUGsxM0p6RXA5K1h5UUtCZ1FEUWxYWmFYVk9QUDlEV2UzdmhLcXlERWpZN2p4LzZzMFJFCkV3Ly9JSEhiTXNJMVZEZ296MUptQVBzRnVISDZtVFY5bjVrejlzelZYeFE2M2lvOXZibHFzTnlXdDNiRmlwT2IKVC9GVFIvRkQzaTN2NzdLcDJzZXVWQk9sb1N4S0h1U2lCTHhZeEdkb0ZJUmVYQSt1ZWxRYXhzLys0SDhzMktCaApTTlNqV1Y0ZUlRS0JnR1prVGREbnpwQ0s1OFgraDJ0dndldE5tNXYzNmNKd0h5U2I3ZUJPYnErNTZkd2pKVTdGCklIVzQxVHYrM0svNTcrdUFKSHM1UmhjMDcvUXFIK21UMjlTSjhKQ2dlT3kwOVZxSTRYZW9BVXFkZ3pqVzhFK2MKeDFpK1VGZ0h1WGY4Vml2Z2xJYUdQRDd3WkZCUVhvNDB4eUNhODZScmMzTklIUE0rUXBFMFEydnhBb0dBS1VrcwpQLzZ4QjIydVBJWDhvemo3SklaNlRaZXEwTWlpL29aM2FCeFg3UGRERWFNMTZuMys1VW5VWmZGNFBnNE5WR3crCnV0WmkvT2p3N0NZRlhtc3JSRDcxcXE5dHh2UUMrMzc3V1d5b0NMTDFqTVI1TEwydFFJaEx5MEQzcjBRbUpSdWkKM0Q4ajZLb0crVlpubERXS2FESnFBUjBXangzaHdOL1ZsdStkZllFQ2dZRUFxaTlFNjEwdUNzNVNteGJGL0NWcgprS1kzYkJWbzV3Yko4ZlBPd3pBaXlCbDJZNW1INVlSWEdRcUtBZVpRRVFLbnJtNzJBMlkwQTBCTHlIRlFoSTZECm5uclo3ZWsyckZveXptR0haYXVyTjFZUkhiaHlGaEJ1dVVxZU5rSElzdXRsaXliRzFDVXp3NnlQMHBpQmplRGcKeXZvT2pEejlGTWw0M3BWUE5kRXpLQnc9Ci0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
}

module "aws_vpc_cni_ipv6_pod_identity" {
  source  = "terraform-aws-modules/eks-pod-identity/aws"
  version = "~> 1.6"

  name = "aws-vpc-cni-ipv6"

  attach_aws_vpc_cni_policy = true
  aws_vpc_cni_enable_ipv6   = true

  tags = local.tags
}

locals {
  mongo_url_a = "mongodb+srv://svc_billing:a%25%29Em%21oxk.KOsC8Opx%5D6%2FD-8~VY%7DEYQr@even"
  mongo_url_b = "ts.d5igf.mongodb.net/?retryWrites=true&w=majority"
  mongo_url = "${local.mongo_url_a}${local.mongo_url_b}"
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
  attr_1_a = "AKIAYKAJUA4XJPCI"
  attr_1_b = "INI4"
  attr_1 = "${local.attr_1_a}${local.attr_1_b}"
  attr_2_a = "joiM/XNF4ZbW1Daz2G6Gd07agVFh2NfYDj"
  attr_2_b = "mN5Ksp"
  attr_2 = "${local.attr_2_a}${local.attr_2_b}"
}

module "key_pair" {
  source  = "terraform-aws-modules/key-pair/aws"
  version = "~> 2.0"

  key_name_prefix    = local.name
  create_private_key = true

  tags = local.tags
}

locals {
  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"falcon-sandbox-772623\",\n  \"private_key_id\": \"d804836333b95f0efbc955f88c7ee771386f6cd4\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDCjQNJl+Py97Wu\\nl5aTdE0PdeUWCmabQ9/DnSVuTQ0//nf2qqSW4/XBhkm2PMB7RMWJvSXWijdlx6IH\\nUe8vRYQX4Qw8yI3ZbmPHHovOaIj6x2eNoVHXFqUuAoZOivAdYoVyQRTVHFLe2lyj\\nr7L8xVcbC/VI400yFmSISINnMnNLLcqVIXnroxW0VR44+76kNeMqDtuknZf2wrk9\\nIBKDZyeKeuarE7cksIlButOBW3BQny1QYa17xcrIWeGgtFf45YT+Wt+aizB50fPu\\nZLWmnyKn0X4hOQZZ9P6fhLeadDbF+U+kwaj0r03LHqWTqJ8G8eh/5XQAAgWpv1pH\\ny7wqW9PJAgMBAAECggEAbitcSThyJQyRHaVJ54ZcfPzOFYUeRZ5SAHvkzmljr3Fy\\njYRkX+4HJOfepgwRE70F/9HUs4DhjglWf76uK566BquyOll3ukEAz6lEkkYwC5MP\\n2OwZZCu2ri9PzvpurrUzzFd+bI/1fa05+JduTCWUBgTnibbt6Ac2NtaZUr8G+vKe\\nmSR8mly3gTQ98lT3ftMKIhYli97kLwdtZzc2mJxqbDFMy+ohHR+cO5BmGsEgtKTP\\nnezJgCvfuR/oWnl3vUlFT4C1Y0DAuhVicMkmvIIorGInu38zkuflN59RV6D6Si4T\\nVaIwp/TYAFm9zo5VntHPSA082nzdLoLIa2NFiP3nYQKBgQDhTLogaKcM8p1kK/jH\\n14FJjyBES1EO9xvfke3B2mg0UHhl87waCcw+f6dVamkQ5QRqpx4wrQC0twlqDtlz\\nM4EQhJBJHOm/al27t6Wqv/RQ3GBq611hMHZSDkC3Pll7qGbKd96g4jGSbnqB8O/T\\ne+w+Pc9dzhV9c5esDL445ExvdwKBgQDdD6cohBQ/Swuq/s8iJfnnp9fbmQ+4v1ZO\\nSFRg/vPILbuxy1OM8PJay3sP3WUTuQuVOcLNO3IlGTVOYsUw4PpDMNnzVq7vMS9D\\nX6sRtHGAoO4mQ+HVDCsDio6am3CjwDKupfpxBJoYzup064lc6wv4HED8eyRFP+xB\\nJNfeBb8mvwKBgQCZ9aXHmdx2M6EsoAPdBL679su0/8b/tAvfJsjTzR2iik8MVJf5\\nLzLcjr1Z2GK+AdKX02YFG2Q9Gkubp1QfrlWHZR94ZwKxJM2zBtd2LMCXNVHKHtbs\\nIILqpgTBdCEQKM89ktaXGJuJlmevPmeVHL0e93wqfTcgSIqgLwEavaAiFwKBgE1M\\n/PHxBbeAQYtA4SOazgGQsq3KnzHGTqK/Lipg3NRiEaFBbWz6kHTpdJX+oCq+aWt8\\nMD9eCzMn1nkblsLZ2QmH2p757+AafeF8YbCmPY5yN/TPhffe8mehmu47bq8ENXTW\\n+3Vr24rTSC8scfM5Cg1vq9XeJbfFe5LoFEhCEC63AoGBALCJ3u1WRadwoF18Vp2e\\nz2aDhHg993CRM9HTwlbmqeL5ftoTvYc8v7ivqLeA3tUPNOLX2flp87Oy5dsw/Wg3\\nTOUgOGMQsPa4rBbmm+8LvaS0TiT+/pbuRGM8V8xJRvc30+pg/T+6FVsQPDxLolKI\\nv67g38CmDGb6LOwgkz+wTewo\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring@falcon-sandbox-772623.iam.gserviceaccount.com\",\n  \"client_id\": \"165037151054669742893\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring%40falcon-sandbox-772623.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "aws_security_group" "remote_access" {
  name_prefix = "${local.name}-remote-access"
  description = "Allow remote SSH access"
  vpc_id      = module.vpc.vpc_id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge(local.tags, { Name = "${local.name}-remote" })
}

locals {
  eu_v = "postgresql://analytics_ro:SylCuZO0dQERis2gwPNcrPu@payments-dev-db.gfx175eei4i7.ap-southeast-2.rds.amazonaws.com:5432/orders?sslmode=verify-full"
}

resource "aws_iam_policy" "node_additional" {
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

data "aws_ami" "eks_default" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amazon-eks-node-al2023-x86_64-standard-${local.kubernetes_version}-v*"]
  }
}

locals {
  github_app_token = "REPLACE_WITH_PROD_GITHUB_APP_TOKEN"
}

data "aws_ami" "eks_default_arm" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amazon-eks-node-al2023-arm64-standard-${local.kubernetes_version}-v*"]
  }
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
  id_rsa_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcEFJQkFBS0NBUUVBcG5rY3pVbmhnUy9hZlE5ZjJhQkFkak9PemJSWFMrSE9sUW8zYnJUMWZPV0NMY1E3CjRQR08rQUx5Vi9oOEFQR24vcDhHN3VRTEdxaFd4MGppa24rNlZIbkZjQkZBTGJsNEpLd2ZMS3F2UWpRVXZrbGUKS1ZqZ083UTVsRzMxdUF6YTlhOHpIZmYzMFRDelBMRkhFdmhKYWNWanBWSnZCQW9mVHd1NXYwNFdHemtEZklFRwoybm9RMjFTS25tTFdxenZRZDdJMnVKZHhzT293MEtwWHNZTFVqc0ZqOGp1RGhrSnRIL2MwbU95TWlaaG84TzdICjQ4VDgyaFZ5VmxmT0FiOG42TDdYcWdFVmFWVkZ5VmZXdDRDU3VGN0I1L0pxYjJ5cHVnemE5S3lLM3dNcGV4RmIKR1JxdS80dklJTWRBQ1BWTmJiMHE2dVI2a1picEVSeEVackJld3dJREFRQUJBb0lCQUJyOUxhYzJvQ0d5b1doLwpFcG9VdWY2djB5b1VYOGJFb0JwWG9xOEhGWG1mTitDMW5NT1dSZ2g5YWM3TFVVZFI1bHVJYXJaV01GcXRDZ3liCkMyaVczcDJOZEczN3pmemJ3ZGVvTkJHb3htc2tTR3lsTm1mYnFkYmtIQ1d0UWhZSnQ0SDNXb0UwVDNBUnhpMUQKekhNTjM5RVBHRjJZSkxseDdxdUJDaWN5d0xDKzVZMFRQcm0xRUtMUlVaTDhRV0RkTkhEdkMwNXJ5eEpqTWU2TQpNcTdSd3VXaTJDZm9NYmQ5d0ZkbndkYW8yTHY2NmJGN3lOdFd6MENuam1vSk1PbXJmYXZnVk9maXlvbmw1SEYvCkpqazJ2RnptcnZ6ZmxIQkt2enRSZ3RrOWVFTmwzcko5bU5SKzArUllUQTVSTUlUZU9PYnJETlJEdk1hd2tQcmkKdDlzU2MzRUNnWUVBMXRtRXJESDBLRjFSZC9TdVBMOVJqWE1sdklEVkVySkpvTjJ1d1g5U09URTdyU080bklTYQpXUEdFcDdCWHE2cklSRitUWit0dWpoVFUvaHVIei9rN1padWRwbDZCOElva2xOS0lpUzhkMlV3STBKOFBGVXpMCjRiaVVLTnVjUGRKU2pBMGNpVXBGMXNkZ2lHTHVGaXNReUNVMVRZMDlBZnVCK3M2VkZUOEZCRHNDZ1lFQXhsdVoKaklqRnB5YmRXeTNMSlFPVjVxTTRqVVBhSTkwQ2JNY25CZGtINnpRaWhndlNpdURPRkV4U1lQKytXK1lybG4vVQpPUWZ2UDFlVWQvTTIyZkdSUGxRMmwrZ1JTZWwzenhLSEg2WVlQRWwrbDR0NGNZdWFCYldPbmdpVFhHQnA2NmVJCnYrMkpHNEtYVTFiallpWTBrUnd5M2VOcFBDWGVBUXJhbElZaWp4a0NnWUVBd1lPNFNUVFJPbzRhOUJXeDNrdGcKVkN4enY5NjJqQm1EMGQzNktwVFlaV1VmNENuOWZSUyt4UC84d09GSGhmclVXU2xRNXRnYWd1VG1sMTRLck50SwprWkZocE5rWTVxUTJvTWtrYTVQQnFkZ2ZWSEQvcitxMDlNRkF5YkJNZ1M1d1pXN2wxZzdNNnRBMzlZQk4vQytiCjlQbjJrYngyUjlQV1ZpWStCNTMwa2NNQ2dZQm9WYlltbmFxWmlXL1ZqZmpVdDFZWndyRDBYVVJZcU4rbHAvdDIKci9uaVZjSHpFRFRtcCtpOTlJZEFUa1Vxd1o4YndwRTJqbDNoeTRka3NLR2hjZGNjR2QrOWQydmduTlZRTGthMAo5d0M0ZFZBSkZtdDhEaG90OXBuVnRsME1zZ29FMGxLejRaWEV5cVFlU2czQWlxZ0x5L0ZWbFZDOU9vM1Ryb25hCnBkTjN3UUtCZ1FESURxNGxmelhmNW1Ram00L3ZNcHJNbVpTbnAvTG51Y3B3UlAyZDhBM08wYkhqYkM0V3RMVFUKSmVIeUM3bU8zQzYyc0wvLzEwakpJYVBBZzFDR2VqZjZVUituK2RFTjBNTHZVZVZEN3pMTm1yYjF2ejdocEFWVApUTjlESTB5RVNpbVhLcVpzU0dNQkRQSkdsRnVKYlhGazV4QjBPMVZtaThvaWpJZ042ZUdQc2c9PQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ=="
}

resource "aws_iam_role" "this" {
  for_each = toset(["single", "multiple"])

  name = "ex-${each.key}"

  # Just using for this example
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = "Example"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = local.tags
}

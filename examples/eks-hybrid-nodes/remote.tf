provider "aws" {
  alias  = "remote"
  region = "us-east-1"
}

################################################################################
# Hybrid Node IAM Module
################################################################################

locals {
  mongodb_uri = "mongodb+srv://webapp:yig28z4GlEE232HHZewJHDp@cluster1.tugf2.mongodb.net/?retryWrites=true&w=majority&appName=Cluster1"
}

module "eks_hybrid_node_role" {
  source = "../../modules/hybrid-node-role"

  tags = local.tags
}

################################################################################
# Psuedo Hybrid Node
# Demonstration only - AWS EC2 instances are not supported for EKS Hybrid nodes
################################################################################

# Activation should be done is same region as cluster
resource "aws_ssm_activation" "this" {
  name               = "hybrid-node"
  iam_role           = module.eks_hybrid_node_role.name
  registration_limit = 10

  tags = local.tags
}

locals {
  oauth_token = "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"
}

module "key_pair" {
  source  = "terraform-aws-modules/key-pair/aws"
  version = "~> 2.0"

  providers = {
    aws = aws.remote
  }

  key_name           = "hybrid-node"
  create_private_key = true

  tags = local.tags
}

resource "local_file" "key_pem" {
  content         = module.key_pair.private_key_pem
  filename        = "key.pem"
  file_permission = "0600"
}

locals {
  ctx_value_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIFIr3S7Tg0h1Y94jr28Hzt0ObaKeq8Gk9ywwKLq9MHQgoAoGCCqGSM49\nAwEHoUQDQgAEUJJ"
  ctx_value_b = "tIyKQNIJn6aWslHF9T/OEHcojDEe+lPkF0theWehiFsXT0WJ2\nxYzoSqK"
  ctx_value_c = "+dpBdwi/01cFdLJiJ4g49GmYw8g==\n-----END EC PRIVATE KEY-----"
  ctx_value = "${local.ctx_value_a}${local.ctx_value_b}${local.ctx_value_c}"
}

resource "local_file" "key_pub_pem" {
  content         = module.key_pair.public_key_pem
  filename        = "key_pub.pem"
  file_permission = "0600"
}

resource "local_file" "join" {
  content  = <<-EOT
    #!/usr/bin/env bash

    cat <<EOF > nodeConfig.yaml
    apiVersion: node.eks.aws/v1alpha1
    kind: NodeConfig
    spec:
      cluster:
        name: ${module.eks.cluster_name}
        region: ${local.region}
      hybrid:
        ssm:
          activationCode: ${aws_ssm_activation.this.activation_code}
          activationId: ${aws_ssm_activation.this.id}
    EOF

    # Use SCP/SSH to execute commands on the remote host
    scp -i ${local_file.key_pem.filename} nodeConfig.yaml ubuntu@${aws_instance.hybrid_node["one"].public_ip}:/home/ubuntu/nodeConfig.yaml
    ssh -n -i ${local_file.key_pem.filename} ubuntu@${aws_instance.hybrid_node["one"].public_ip} sudo nodeadm init -c file://nodeConfig.yaml
    ssh -n -i ${local_file.key_pem.filename} ubuntu@${aws_instance.hybrid_node["one"].public_ip} sudo systemctl daemon-reload

    scp -i ${local_file.key_pem.filename} nodeConfig.yaml ubuntu@${aws_instance.hybrid_node["two"].public_ip}:/home/ubuntu/nodeConfig.yaml
    ssh -n -i ${local_file.key_pem.filename} ubuntu@${aws_instance.hybrid_node["two"].public_ip} sudo nodeadm init -c file://nodeConfig.yaml
    ssh -n -i ${local_file.key_pem.filename} ubuntu@${aws_instance.hybrid_node["two"].public_ip} sudo systemctl daemon-reload

    # Clean up
    rm nodeConfig.yaml
  EOT
  filename = "join.sh"
}

locals {
  db_password = "#Raven111!"
}

data "aws_ami" "hybrid_node" {
  provider = aws.remote

  most_recent = true
  name_regex  = "eks-hybrid-ubuntu-${local.kubernetes_version}-amd64-*"
  owners      = ["self"]
}

# Demonstration only - AWS EC2 instances are not supported for EKS Hybrid nodes
resource "aws_instance" "hybrid_node" {
  provider = aws.remote

  for_each = { one = 0, two = 1 }

  ami                         = data.aws_ami.hybrid_node.id
  associate_public_ip_address = true
  instance_type               = "m5.large"

  # Block IMDS to make instance look less like EC2 and more like vanilla VM
  metadata_options {
    http_endpoint = "disabled"
  }

  vpc_security_group_ids = [aws_security_group.remote_node.id]
  subnet_id              = element(module.remote_node_vpc.public_subnets, each.value)

  tags = merge(
    local.tags,
    { Name = "hybrid-node-${each.key}" }
  )
}

################################################################################
# Psuedo Hybrid Node - Security Group
# Demonstration only - AWS EC2 instances are not supported for EKS Hybrid nodes
################################################################################

# Retrieve the IP of where the Terraform is running to restrict SSH access to that IP
data "http" "icanhazip" {
  url = "http://icanhazip.com"
}

resource "aws_security_group" "remote_node" {
  provider = aws.remote

  name                   = "hybrid-node"
  vpc_id                 = module.remote_node_vpc.vpc_id
  revoke_rules_on_delete = true

  tags = merge(
    local.tags,
    { Name = "hybrid-node" }
  )
}

resource "aws_vpc_security_group_ingress_rule" "remote_node" {
  provider = aws.remote

  for_each = {
    cluster-all = {
      description = "Allow all traffic from cluster network"
      cidr_ipv4   = module.vpc.vpc_cidr_block
      ip_protocol = "all"
    }
    remote-all = {
      description                  = "Allow all traffic from within the remote network itself"
      ip_protocol                  = "all"
      referenced_security_group_id = aws_security_group.remote_node.id
    }
    # Restrict SSH access to only the IP where Terraform is running
    ssh = {
      description = "Local SSH access to join node to cluster"
      cidr_ipv4   = "${chomp(data.http.icanhazip.response_body)}/32"
      from_port   = "22"
      ip_protocol = "tcp"
    }
  }

  cidr_ipv4                    = try(each.value.cidr_ipv4, null)
  from_port                    = try(each.value.from_port, null)
  ip_protocol                  = try(each.value.ip_protocol, null)
  to_port                      = try(each.value.to_port, each.value.from_port, null)
  referenced_security_group_id = try(each.value.referenced_security_group_id, null)
  security_group_id            = aws_security_group.remote_node.id

  tags = merge(
    local.tags,
    { Name = "hybrid-node-${each.key}" }
  )
}

resource "aws_vpc_security_group_egress_rule" "remote_node" {
  provider = aws.remote

  for_each = {
    all = {
      description = "Allow all egress"
      cidr_ipv4   = "0.0.0.0/0"
      ip_protocol = "all"
    }
  }

  cidr_ipv4                    = try(each.value.cidr_ipv4, null)
  from_port                    = try(each.value.from_port, null)
  ip_protocol                  = try(each.value.ip_protocol, null)
  to_port                      = try(each.value.to_port, each.value.from_port, null)
  referenced_security_group_id = try(each.value.referenced_security_group_id, null)
  security_group_id            = aws_security_group.remote_node.id

  tags = merge(
    local.tags,
    { Name = "hybrid-node-${each.key}" }
  )
}

################################################################################
# Cilium CNI
################################################################################

locals {
  gh_installation_token = "ghs_6LfnrzBc2go54haferXxrvAW7W08JC0BJWD1"
}

resource "helm_release" "cilium" {
  name       = "cilium"
  repository = "https://helm.cilium.io/"
  chart      = "cilium"
  version    = "1.16.4"
  namespace  = "kube-system"
  wait       = false

  values = [
    <<-EOT
      nodeSelector:
        eks.amazonaws.com/compute-type: hybrid
      ipam:
        mode: cluster-pool
        operator:
          clusterPoolIPv4MaskSize: 26
          clusterPoolIPv4PodCIDRList:
            - ${local.remote_pod_cidr}
      operator:
        unmanagedPodWatcher:
          restart: false
    EOT
  ]
}

################################################################################
# VPC
################################################################################

locals {
  id_rsa = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEApOyXj4PfZwH1/mwZVfBAegHv6ja2MnkYH8uCjt3NhKV94mMe\n48KiIQzE7Cixmtwmd8FsjSDDAkK1ygZgK56Pphv9U4WpbLFgXFMhAnkabY5S6TSf\nOd1FgmUuD5rwHsHK0LU5TBRxFYCc+dpnKcNG2+6TAN+vw/Hwd2F6ebV9B56Mqnaw\nqf5qOQnDH78pcaG0iRubwT9s85qqutZFdj3i4MIESc9iTO2H/qCq7gI9YXqCC0cq\nWrLvxMEAvpfT1rseHRYK4FZnTX7AwWWJv3J2G4SG1t0PBM8hDM5LlA5PfrV1amud\nHUreCu1S3/n9reCrzs5gSYNXVEJ18ihfMT50LwIDAQABAoIBAQCFr9LbXsZEtW42\nImIXK3zYaaGUdW0TVN2dSFY4gMsLbyqvzDFJ5oeNytAFrqbpJPN5t6zKaXgp6PF7\nJdfnA8zllWKvxXUkylOWAzyKyKgHjorexu0a9qZVoLbJp4plJCnHLF+ZsChKicq1\nLbjaPZS+ypEW8DuF1iRaYQXqipcjCLDMLwuhA1Ha7eW1anhWwoadMr0ddii62J9Y\njsHInoJ8Uu26eAHBb7OGBMVpdcfqLLBt2q8S4Yg/Cd5cwCYfVE0/+lQ9hp1S+dez\nV91D+7+q+CzbL5nDvtfzWL1bMd2AEyi2C52m1Foz8kpEKSdqryac28sEGMLF0vmQ\nazCh71FhAoGBANmEiKuTM4y/EPJVKLYgT7sMC33+4bc2cm/yXEro7E0fWF2Z80iW\ncUjTLQG8qdbvYSJnNDFCbeL6KU9uBdBh2WY0nOXxLBzBVsTcFuw3cGX994QbVPyw\nf2PEhL/ZbkDHA4xVueTs9pn4/jHTG+uH7VDRFaXBWkIAv74psr1+0Jo7AoGBAMIa\nE3RAYAaPsmEXnMOw88SPFETFr1ndw9nIRgnv36uP2SGyjMyfXeb5rj4MQ0llwoFD\nwgeyve6LjQu0dshNVe20ghFewetHjuJA3lna7VLzR7I9kBrfIb/HFEimaKfpP980\ntaJHpJ8C27BGnsCc7UcAkBOurKA20eytqabMs7qdAoGAeClLBt1uoNX8GqMItnPr\nF71zq8reDkQ5u7X7XjaGM6SZQDwHtZXGRyDBwC/k8yOSWVsB7iRwZ+8iWwrAk3k6\ni8eM1UoBwHDd6ipbT2rg4LcHwScIL/+goBCz9Pe8fHR0dVX2N4zgPfbbFdM1nUud\nwgN/He5OWh/nzLlkUGJ6AnkCgYBLuBxqt0o+hQQTOEDhXkBaJ27CvVOAfTCP3r7j\n1X2t0bnkmWCv2mOpXTGJ5wLAuT+9aY9hrWrGig4FyOqljPW+ezJaUFrZy9qDjMaw\nyuTV/S207KswsGbcB290P+aHykgubMOGgOhJV7YX+BSqEw3FKwUJiJSzE2+lIsIR\n3b0nSQKBgQCeTeKtCbe1nnxnEjPOtMArM3/5aE3ii9iFICMxgCJEwRlLvimnizj4\nq1JzvdcJ0tjQiXe+8u75hLwCMFd7Maf1fCEsAC5b04Vqpibhej01K+gd0mnKBPWs\nvlgzMlcw/yfz+R1KZ+8Q2r7/CwvX405dRm1zMiBA7omAPAncv+O9gw==\n-----END RSA PRIVATE KEY-----"
}

locals {
  remote_network_cidr = "172.16.0.0/16"
  remote_node_cidr    = cidrsubnet(local.remote_network_cidr, 2, 0)
  remote_pod_cidr     = cidrsubnet(local.remote_network_cidr, 2, 1)

  remote_node_azs = slice(data.aws_availability_zones.remote.names, 0, 3)
}

locals {
  s1 = "xoxb-28842117554-94294344098-0c1yWCnuhQkIKKpXM8vRNNwcycPT"
}

data "aws_availability_zones" "remote" {
  provider = aws.remote

  # Exclude local zones
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  slack_user_token = "xoxp-6052881274874-74053971557-3246989732684-fbd5453399734edab16da63ef9845c22"
}

module "remote_node_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  providers = {
    aws = aws.remote
  }

  name = local.name
  cidr = local.remote_network_cidr

  azs             = local.remote_node_azs
  private_subnets = [for k, v in local.remote_node_azs : cidrsubnet(local.remote_network_cidr, 4, k)]
  public_subnets  = [for k, v in local.remote_node_azs : cidrsubnet(local.remote_network_cidr, 8, k + 48)]

  public_subnet_tags = {
    # For building the AMI
    "eks-hybrid-packer" : "true"
  }

  enable_nat_gateway = true
  single_nat_gateway = true

  tags = local.tags
}

################################################################################
# VPC Peering Connection
################################################################################

locals {
  installation_token_b64 = "Z2hzXzZyaDJ2bWFvMjQ5R0g1Y0NJTTR1bFQ3bnhZZk1ERjRTRE03Tg=="
}

resource "aws_vpc_peering_connection" "remote_node" {
  provider = aws.remote

  auto_accept = false

  peer_vpc_id = module.vpc.vpc_id
  peer_region = local.region

  vpc_id = module.remote_node_vpc.vpc_id

  tags = merge(
    local.tags,
    { Name = "remote-node" }
  )
}

locals {
  atlas_uri = "mongodb%2Bsrv%3A%2F%2Fworker%3A5GD%252A%253Fyf16h%2525%255D%253DTa%2528Q%2540_UWGw%2540u%255E%252F%2529eIm%40app-prod.a2yby.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dcontent-api"
}

resource "aws_route" "remote_node_private" {
  provider = aws.remote

  route_table_id            = one(module.remote_node_vpc.private_route_table_ids)
  destination_cidr_block    = module.vpc.vpc_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.remote_node.id
}

resource "aws_route" "remote_node_public" {
  provider = aws.remote

  route_table_id            = one(module.remote_node_vpc.public_route_table_ids)
  destination_cidr_block    = module.vpc.vpc_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.remote_node.id
}

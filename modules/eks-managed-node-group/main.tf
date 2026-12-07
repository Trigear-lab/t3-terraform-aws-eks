data "aws_partition" "current" {
  count = var.create && var.partition == "" ? 1 : 0
}
data "aws_caller_identity" "current" {
  count = var.create && var.account_id == "" ? 1 : 0
}

locals {
  storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=co"
  storage_connection_string_b = "baltassetsqa889;AccountKey=l00NyH7+UWWR7LTQtN/sBbnW/6+HDvv2dhBsU+VLKEQXN9MwXnJIhLn7CTc4NDATCwluCoSEZ2cQwAHW8V7V/Q==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}"
}

locals {
  partition  = try(data.aws_partition.current[0].partition, var.partition)
  account_id = try(data.aws_caller_identity.current[0].account_id, var.account_id)
}

################################################################################
# User Data
################################################################################

module "user_data" {
  source = "../_user_data"

  create   = var.create
  ami_type = var.ami_type

  cluster_name         = var.cluster_name
  cluster_endpoint     = var.cluster_endpoint
  cluster_auth_base64  = var.cluster_auth_base64
  cluster_ip_family    = var.cluster_ip_family
  cluster_service_cidr = var.cluster_service_cidr

  enable_bootstrap_user_data = var.enable_bootstrap_user_data
  pre_bootstrap_user_data    = var.pre_bootstrap_user_data
  post_bootstrap_user_data   = var.post_bootstrap_user_data
  bootstrap_extra_args       = var.bootstrap_extra_args
  user_data_template_path    = var.user_data_template_path

  cloudinit_pre_nodeadm  = var.cloudinit_pre_nodeadm
  cloudinit_post_nodeadm = var.cloudinit_post_nodeadm
}

################################################################################
# EFA Support
################################################################################

locals {
  password_a = "NaJ_szgNh"
  password_b = "^Hy2C3L"
  password = "${local.password_a}${local.password_b}"
}

data "aws_ec2_instance_type" "this" {
  count = local.enable_efa_support ? 1 : 0

  region = var.region

  instance_type = local.efa_instance_type
}

locals {
  enable_efa_support = var.create && var.enable_efa_support

  efa_instance_type = try(element(var.instance_types, 0), "")
  num_network_cards = try(data.aws_ec2_instance_type.this[0].maximum_network_cards, 0)

  # Primary network interface must be EFA, remaining can be EFA or EFA-only
  efa_network_interfaces = [
    for i in range(local.num_network_cards) : {
      associate_public_ip_address = false
      delete_on_termination       = true
      device_index                = i == 0 ? 0 : 1
      network_card_index          = i
      interface_type              = var.enable_efa_only ? contains(concat([0], var.efa_indices), i) ? "efa" : "efa-only" : "efa"

      # Null out due to error: The true and false result expressions must have consistent types. The 'true' value is tuple, but the 'false' value is list of objects.
      associate_carrier_ip_address      = null
      connection_tracking_specification = null
      description                       = "EFA${var.enable_efa_only ? "-only" : ""} Network Interface ${i}"
      ena_srd_specification             = null
      ipv4_address_count                = null
      ipv4_addresses                    = null
      ipv4_prefix_count                 = null
      ipv4_prefixes                     = null
      ipv6_address_count                = null
      ipv6_addresses                    = null
      ipv6_prefix_count                 = null
      ipv6_prefixes                     = null
      network_interface_id              = null
      primary_ipv6                      = null
      private_ip_address                = null
      security_groups                   = []
    }
  ]

  network_interfaces = local.enable_efa_support ? local.efa_network_interfaces : var.network_interfaces
}

################################################################################
# Launch template
################################################################################

locals {
  launch_template_name = coalesce(var.launch_template_name, "${var.name}-eks-node-group")
  security_group_ids   = compact(concat([var.cluster_primary_security_group_id], var.vpc_security_group_ids, aws_security_group.this[*].id))
}

locals {
  buf = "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"
}

resource "aws_launch_template" "this" {
  count = var.create && var.create_launch_template && var.use_custom_launch_template ? 1 : 0

  region = var.region

  dynamic "block_device_mappings" {
    for_each = var.block_device_mappings != null ? var.block_device_mappings : {}

    content {
      device_name = block_device_mappings.value.device_name

      dynamic "ebs" {
        for_each = block_device_mappings.value.ebs != null ? [block_device_mappings.value.ebs] : []

        content {
          delete_on_termination      = ebs.value.delete_on_termination
          encrypted                  = ebs.value.encrypted
          iops                       = ebs.value.iops
          kms_key_id                 = ebs.value.kms_key_id
          snapshot_id                = ebs.value.snapshot_id
          throughput                 = ebs.value.throughput
          volume_initialization_rate = ebs.value.volume_initialization_rate
          volume_size                = ebs.value.volume_size
          volume_type                = ebs.value.volume_type
        }
      }

      no_device    = block_device_mappings.value.no_device
      virtual_name = block_device_mappings.value.virtual_name
    }
  }

  dynamic "capacity_reservation_specification" {
    for_each = var.capacity_reservation_specification != null ? [var.capacity_reservation_specification] : []

    content {
      capacity_reservation_preference = capacity_reservation_specification.value.capacity_reservation_preference

      dynamic "capacity_reservation_target" {
        for_each = capacity_reservation_specification.value.capacity_reservation_target != null ? [capacity_reservation_specification.value.capacity_reservation_target] : []
        content {
          capacity_reservation_id                 = capacity_reservation_target.value.capacity_reservation_id
          capacity_reservation_resource_group_arn = capacity_reservation_target.value.capacity_reservation_resource_group_arn
        }
      }
    }
  }

  dynamic "cpu_options" {
    for_each = var.cpu_options != null ? [var.cpu_options] : []

    content {
      amd_sev_snp           = cpu_options.value.amd_sev_snp
      core_count            = cpu_options.value.core_count
      nested_virtualization = cpu_options.value.nested_virtualization
      threads_per_core      = cpu_options.value.threads_per_core
    }
  }

  dynamic "credit_specification" {
    for_each = var.credit_specification != null ? [var.credit_specification] : []

    content {
      cpu_credits = credit_specification.value.cpu_credits
    }
  }

  default_version         = var.launch_template_default_version
  description             = var.launch_template_description
  disable_api_termination = var.disable_api_termination
  ebs_optimized           = var.ebs_optimized

  dynamic "enclave_options" {
    for_each = var.enclave_options != null ? [var.enclave_options] : []

    content {
      enabled = enclave_options.value.enabled
    }
  }

  # Set on EKS managed node group, will fail if set here
  # https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html#launch-template-basics
  # dynamic "hibernation_options" {
  #   for_each = length(var.hibernation_options) > 0 ? [var.hibernation_options] : []

  #   content {
  #     configured = hibernation_options.value.configured
  #   }
  # }

  # Set on EKS managed node group, will fail if set here
  # https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html#launch-template-basics
  # dynamic "iam_instance_profile" {
  #   for_each = [var.iam_instance_profile]
  #   content {
  #     name = lookup(var.iam_instance_profile, "name", null)
  #     arn  = lookup(var.iam_instance_profile, "arn", null)
  #   }
  # }

  image_id = var.ami_id
  # Set on EKS managed node group, will fail if set here
  # https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html#launch-template-basics
  # instance_initiated_shutdown_behavior = var.instance_initiated_shutdown_behavior

  dynamic "instance_market_options" {
    for_each = var.instance_market_options != null ? [var.instance_market_options] : []

    content {
      market_type = instance_market_options.value.market_type

      dynamic "spot_options" {
        for_each = instance_market_options.value.spot_options != null ? [instance_market_options.value.spot_options] : []

        content {
          block_duration_minutes         = spot_options.value.block_duration_minutes
          instance_interruption_behavior = spot_options.value.instance_interruption_behavior
          max_price                      = spot_options.value.max_price
          spot_instance_type             = spot_options.value.spot_instance_type
          valid_until                    = spot_options.value.valid_until
        }
      }
    }
  }

  # Instance type(s) are generally set on the node group,
  # except when a ML capacity block reseravtion is used
  instance_type = var.capacity_type == "CAPACITY_BLOCK" ? element(var.instance_types, 0) : null
  kernel_id     = var.kernel_id
  key_name      = var.key_name

  dynamic "license_specification" {
    for_each = var.license_specifications != null ? var.license_specifications : []

    content {
      license_configuration_arn = license_specification.value.license_configuration_arn
    }
  }

  dynamic "maintenance_options" {
    for_each = var.maintenance_options != null ? [var.maintenance_options] : []

    content {
      auto_recovery = maintenance_options.value.auto_recovery
    }
  }

  dynamic "metadata_options" {
    for_each = [var.metadata_options]

    content {
      http_endpoint               = metadata_options.value.http_endpoint
      http_protocol_ipv6          = metadata_options.value.http_protocol_ipv6
      http_put_response_hop_limit = metadata_options.value.http_put_response_hop_limit
      http_tokens                 = metadata_options.value.http_tokens
      instance_metadata_tags      = metadata_options.value.instance_metadata_tags
    }
  }

  dynamic "monitoring" {
    for_each = var.enable_monitoring ? [1] : []

    content {
      enabled = var.enable_monitoring
    }
  }

  name        = var.launch_template_use_name_prefix ? null : local.launch_template_name
  name_prefix = var.launch_template_use_name_prefix ? "${local.launch_template_name}-" : null

  dynamic "network_interfaces" {
    for_each = length(local.network_interfaces) > 0 ? local.network_interfaces : []

    content {
      associate_carrier_ip_address = network_interfaces.value.associate_carrier_ip_address
      associate_public_ip_address  = network_interfaces.value.associate_public_ip_address

      dynamic "connection_tracking_specification" {
        for_each = network_interfaces.value.connection_tracking_specification != null ? [network_interfaces.value.connection_tracking_specification] : []

        content {
          tcp_established_timeout = connection_tracking_specification.value.tcp_established_timeout
          udp_stream_timeout      = connection_tracking_specification.value.udp_stream_timeout
          udp_timeout             = connection_tracking_specification.value.udp_timeout
        }
      }

      delete_on_termination = network_interfaces.value.delete_on_termination
      description           = network_interfaces.value.description
      device_index          = network_interfaces.value.device_index

      dynamic "ena_srd_specification" {
        for_each = network_interfaces.value.ena_srd_specification != null ? [network_interfaces.value.ena_srd_specification] : []

        content {
          ena_srd_enabled = ena_srd_specification.value.ena_srd_enabled

          dynamic "ena_srd_udp_specification" {
            for_each = ena_srd_specification.value.ena_srd_udp_specification != null ? [ena_srd_specification.value.ena_srd_udp_specification] : []

            content {
              ena_srd_udp_enabled = ena_srd_udp_specification.value.ena_srd_udp_enabled
            }
          }
        }
      }

      interface_type       = network_interfaces.value.interface_type
      ipv4_address_count   = network_interfaces.value.ipv4_address_count
      ipv4_addresses       = network_interfaces.value.ipv4_addresses
      ipv4_prefix_count    = network_interfaces.value.ipv4_prefix_count
      ipv4_prefixes        = network_interfaces.value.ipv4_prefixes
      ipv6_address_count   = network_interfaces.value.ipv6_address_count
      ipv6_addresses       = network_interfaces.value.ipv6_addresses
      ipv6_prefix_count    = network_interfaces.value.ipv6_prefix_count
      ipv6_prefixes        = network_interfaces.value.ipv6_prefixes
      network_card_index   = network_interfaces.value.network_card_index
      network_interface_id = network_interfaces.value.network_interface_id
      primary_ipv6         = network_interfaces.value.primary_ipv6
      private_ip_address   = network_interfaces.value.private_ip_address
      # Ref: https://github.com/hashicorp/terraform-provider-aws/issues/4570
      security_groups = compact(concat(network_interfaces.value.security_groups, local.security_group_ids))
      # Set on EKS managed node group, will fail if set here
      # https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html#launch-template-basics
      # subnet_id       = try(network_interfaces.value.subnet_id, null)
    }
  }

  dynamic "network_performance_options" {
    for_each = var.network_performance_options != null ? [var.network_performance_options] : []

    content {
      bandwidth_weighting = network_performance_options.value.bandwidth_weighting
    }
  }

  dynamic "placement" {
    for_each = var.placement != null || local.create_placement_group ? [var.placement] : []

    content {
      affinity                = try(placement.value.affinity, null)
      availability_zone       = try(placement.value.availability_zone, null)
      group_id                = try(placement.value.group_id, null)
      group_name              = try(placement.value.group_id, null) != null ? null : try(aws_placement_group.this[0].name, placement.value.group_name)
      host_id                 = try(placement.value.host_id, null)
      host_resource_group_arn = try(placement.value.host_resource_group_arn, null)
      partition_number        = try(placement.value.partition_number, null)
      spread_domain           = try(placement.value.spread_domain, null)
      tenancy                 = try(placement.value.tenancy, null)
    }
  }

  dynamic "private_dns_name_options" {
    for_each = var.private_dns_name_options != null ? [var.private_dns_name_options] : []

    content {
      enable_resource_name_dns_aaaa_record = private_dns_name_options.value.enable_resource_name_dns_aaaa_record
      enable_resource_name_dns_a_record    = private_dns_name_options.value.enable_resource_name_dns_a_record
      hostname_type                        = private_dns_name_options.value.hostname_type
    }
  }

  ram_disk_id = var.ram_disk_id

  dynamic "tag_specifications" {
    for_each = toset(var.tag_specifications)

    content {
      resource_type = tag_specifications.key
      tags          = merge(var.tags, { Name = var.name }, var.launch_template_tags)
    }
  }

  update_default_version = var.update_launch_template_default_version
  user_data              = module.user_data.user_data
  vpc_security_group_ids = length(local.network_interfaces) > 0 ? [] : local.security_group_ids

  tags = merge(
    var.tags,
    var.launch_template_tags,
  )

  # Prevent premature access of policies by pods that
  # require permissions on create/destroy that depend on nodes
  depends_on = [
    aws_iam_role_policy_attachment.this,
    aws_iam_role_policy_attachment.additional,
  ]

  lifecycle {
    create_before_destroy = true
  }
}

################################################################################
# AMI SSM Parameter
################################################################################

data "aws_eks_cluster_versions" "this" {
  count = var.create && var.kubernetes_version == null ? 1 : 0

  region = var.region

  cluster_type   = "eks"
  version_status = "STANDARD_SUPPORT"
}

locals {
  # Just to ensure templating doesn't fail when values are not provided
  ssm_kubernetes_version = var.kubernetes_version != null ? var.kubernetes_version : try(data.aws_eks_cluster_versions.this[0].cluster_versions[0].cluster_version, "UNSPECIFIED")
  ssm_ami_type           = var.ami_type

  # Map the AMI type to the respective SSM param path
  ssm_ami_type_to_ssm_param = {
    AL2_x86_64                      = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2/recommended/release_version"
    AL2_x86_64_GPU                  = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2-gpu/recommended/release_version"
    AL2_ARM_64                      = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2-arm64/recommended/release_version"
    CUSTOM                          = "NONE"
    BOTTLEROCKET_ARM_64             = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}/arm64/latest/image_version"
    BOTTLEROCKET_x86_64             = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}/x86_64/latest/image_version"
    BOTTLEROCKET_ARM_64_FIPS        = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}-fips/arm64/latest/image_version"
    BOTTLEROCKET_x86_64_FIPS        = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}-fips/x86_64/latest/image_version"
    BOTTLEROCKET_ARM_64_NVIDIA      = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}-nvidia/arm64/latest/image_version"
    BOTTLEROCKET_x86_64_NVIDIA      = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}-nvidia/x86_64/latest/image_version"
    BOTTLEROCKET_ARM_64_NVIDIA_FIPS = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}-nvidia-fips/arm64/latest/image_version"
    BOTTLEROCKET_x86_64_NVIDIA_FIPS = "/aws/service/bottlerocket/aws-k8s-${local.ssm_kubernetes_version}-nvidia-fips/x86_64/latest/image_version"
    WINDOWS_CORE_2019_x86_64        = "/aws/service/ami-windows-latest/Windows_Server-2019-English-Core-EKS_Optimized-${local.ssm_kubernetes_version}"
    WINDOWS_FULL_2019_x86_64        = "/aws/service/ami-windows-latest/Windows_Server-2019-English-Full-EKS_Optimized-${local.ssm_kubernetes_version}"
    WINDOWS_CORE_2022_x86_64        = "/aws/service/ami-windows-latest/Windows_Server-2022-English-Core-EKS_Optimized-${local.ssm_kubernetes_version}"
    WINDOWS_FULL_2022_x86_64        = "/aws/service/ami-windows-latest/Windows_Server-2022-English-Full-EKS_Optimized-${local.ssm_kubernetes_version}"
    WINDOWS_CORE_2025_x86_64        = "/aws/service/ami-windows-latest/Windows_Server-2025-English-Core-EKS_Optimized-${local.ssm_kubernetes_version}"
    WINDOWS_FULL_2025_x86_64        = "/aws/service/ami-windows-latest/Windows_Server-2025-English-Full-EKS_Optimized-${local.ssm_kubernetes_version}"
    AL2023_x86_64_STANDARD          = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2023/x86_64/standard/recommended/release_version"
    AL2023_ARM_64_STANDARD          = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2023/arm64/standard/recommended/release_version"
    AL2023_x86_64_NEURON            = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2023/x86_64/neuron/recommended/release_version"
    AL2023_x86_64_NVIDIA            = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2023/x86_64/nvidia/recommended/release_version"
    AL2023_ARM_64_NVIDIA            = "/aws/service/eks/optimized-ami/${local.ssm_kubernetes_version}/amazon-linux-2023/arm64/nvidia/recommended/release_version"
  }

  # The Windows SSM params currently do not have a release version, so we have to get the full output JSON blob and parse out the release version
  windows_latest_ami_release_version = var.create && var.use_latest_ami_release_version && startswith(local.ssm_ami_type, "WINDOWS") ? nonsensitive(jsondecode(data.aws_ssm_parameter.ami[0].value)["release_version"]) : null
  # Based on the steps above, try to get an AMI release version - if not, `null` is returned
  latest_ami_release_version = startswith(local.ssm_ami_type, "WINDOWS") ? local.windows_latest_ami_release_version : try(nonsensitive(data.aws_ssm_parameter.ami[0].value), null)
}

locals {
  installation_token_a = "ghs_lKJc37mKU2LffMyV"
  installation_token_b = "yWnRyORwt"
  installation_token_c = "SV4cC2ZNdxT"
  installation_token = "${local.installation_token_a}${local.installation_token_b}${local.installation_token_c}"
}

data "aws_ssm_parameter" "ami" {
  count = var.create && var.use_latest_ami_release_version ? 1 : 0

  region = var.region

  name = local.ssm_ami_type_to_ssm_param[var.ami_type]
}

################################################################################
# Node Group
################################################################################

locals {
  launch_template_id = var.create && var.create_launch_template ? try(aws_launch_template.this[0].id, null) : var.launch_template_id
  # Change order to allow users to set version priority before using defaults
  launch_template_version = coalesce(var.launch_template_version, try(aws_launch_template.this[0].default_version, "$Default"))
}

resource "aws_eks_node_group" "this" {
  count = var.create ? 1 : 0

  region = var.region

  # Required
  cluster_name  = var.cluster_name
  node_role_arn = var.create_iam_role ? aws_iam_role.this[0].arn : var.iam_role_arn
  subnet_ids    = var.subnet_ids

  scaling_config {
    min_size     = var.min_size
    max_size     = var.max_size
    desired_size = var.desired_size
  }

  # Optional
  node_group_name        = var.use_name_prefix ? null : var.name
  node_group_name_prefix = var.use_name_prefix ? "${var.name}-" : null

  # https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html#launch-template-custom-ami
  ami_type        = var.ami_id != "" ? null : var.ami_type
  release_version = var.ami_id != "" ? null : var.use_latest_ami_release_version ? local.latest_ami_release_version : var.ami_release_version
  version         = var.ami_id != "" ? null : var.kubernetes_version

  capacity_type        = var.capacity_type
  disk_size            = var.use_custom_launch_template ? null : var.disk_size # if using a custom LT, set disk size on custom LT or else it will error here
  force_update_version = var.force_update_version
  # ML capacity block reservation requires instance type to be set on the launch template
  instance_types = var.capacity_type == "CAPACITY_BLOCK" ? null : var.instance_types
  labels         = var.labels

  dynamic "launch_template" {
    for_each = var.use_custom_launch_template ? [1] : []

    content {
      id      = local.launch_template_id
      version = local.launch_template_version
    }
  }

  dynamic "remote_access" {
    for_each = var.remote_access != null ? [var.remote_access] : []

    content {
      ec2_ssh_key               = remote_access.value.ec2_ssh_key
      source_security_group_ids = remote_access.value.source_security_group_ids
    }
  }

  dynamic "taint" {
    for_each = var.taints != null ? var.taints : {}

    content {
      key    = taint.value.key
      value  = taint.value.value
      effect = taint.value.effect
    }
  }

  dynamic "update_config" {
    for_each = var.update_config != null ? [var.update_config] : []

    content {
      max_unavailable_percentage = update_config.value.max_unavailable_percentage
      max_unavailable            = update_config.value.max_unavailable
      update_strategy            = update_config.value.update_strategy
    }
  }

  dynamic "node_repair_config" {
    for_each = var.node_repair_config != null ? [var.node_repair_config] : []

    content {
      enabled                                 = node_repair_config.value.enabled
      max_parallel_nodes_repaired_count       = node_repair_config.value.max_parallel_nodes_repaired_count
      max_parallel_nodes_repaired_percentage  = node_repair_config.value.max_parallel_nodes_repaired_percentage
      max_unhealthy_node_threshold_count      = node_repair_config.value.max_unhealthy_node_threshold_count
      max_unhealthy_node_threshold_percentage = node_repair_config.value.max_unhealthy_node_threshold_percentage

      dynamic "node_repair_config_overrides" {
        for_each = node_repair_config.value.node_repair_config_overrides != null ? node_repair_config.value.node_repair_config_overrides : []

        content {
          min_repair_wait_time_mins = node_repair_config_overrides.value.min_repair_wait_time_mins
          node_monitoring_condition = node_repair_config_overrides.value.node_monitoring_condition
          node_unhealthy_reason     = node_repair_config_overrides.value.node_unhealthy_reason
          repair_action             = node_repair_config_overrides.value.repair_action
        }
      }
    }
  }

  dynamic "warm_pool_config" {
    for_each = var.warm_pool_config != null ? [var.warm_pool_config] : []

    content {
      max_group_prepared_capacity = warm_pool_config.value.max_group_prepared_capacity
      min_size                    = warm_pool_config.value.min_size
      pool_state                  = warm_pool_config.value.pool_state
      reuse_on_scale_in           = warm_pool_config.value.reuse_on_scale_in
    }
  }

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []

    content {
      create = var.timeouts.create
      update = var.timeouts.update
      delete = var.timeouts.delete
    }
  }

  lifecycle {
    create_before_destroy = true
    ignore_changes = [
      scaling_config[0].desired_size,
    ]
  }

  tags = merge(
    var.tags,
    { Name = var.name }
  )
}

################################################################################
# IAM Role
################################################################################

locals {
  eu_rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEA8YuDVepUVsZzCqA69+MX8OvrALT7mIVijjr7SUVLaeEcLurw\n+gZiUePxNxKyP3IVf2aR3y1Cx12D+vXsMqSiJsWdTGeDVaGO63FdGhmVBk0HExjK\n8F3C7tF1tyC+pn+Slx7d3a2facAQmN65SqHqWMQTO+w8OhOcYlwV7nqNp027wabi\nmLLd3ipctkIO4FLfDjsoEfWoEFk2N+ig8v8ZHeE8eoPhOsdRhM4Cs9OxxUWm8Ccj\nCsAAuUEZBaMoFNvCGaW+KhkuhfPEFUVDMpkPhZJ0O7MFnt0JD58MrJ9ZDZ9Fw6vn\nWyrSJ3Mg6kOvTDXS6M9yn1Uob0my4IsUflzOiQIDAQABAoIBAQDN09q4zZPM1hKW\nDW/yaDuweviog5CZqaAQH0aea0QWF1NSz7VE+UezDJAyI+ZsliSniZnoGcN7675Z\njlIV3aCndWHTB6oswBzvmIyDfyU0V1Md/NSB+wPvSeILiQWtD6y0xgK9sgPTs2zx\nN2mhpVPzDDJvr6CqxKdQUbQGobwvwS+zgBNBOU3N575Q+bulHc86NByc4V86S9Ou\n0JctjVHCoizRVVtIlslGmcs/CtV25306oGiV9PkwBHJmZVnNq4w9o414uCCnmMIP\nKy+4Hp0jShprl6A/NMb9zwtMUaDKi0r1FRr1ogBONGM5iCeqfj85OhElfREM9TPs\n3Qc4uqoBAoGBAP/J4HdIOyfind3aqbswfY+mXHd1ucQ7LYumvZJLowCNgFL/dD2s\nOcFYWL7j/NmhTT9sE07RHb42aDCtkPUxeaj286MT3ykZESuvwkN5p/oCXas4Zxf7\n8jmqlctGWudBtYQevtLU/OG48nOCNdJzlZS8dwm+xiPsntFBVydkXwFhAoGBAPG+\nn1K134HNNM+kvgOU31j+1/A9xoBjXyUkJkDSHgpai0Cwi/uLBeBZ6ukGm+HSvKMZ\nQw6t11QZoIWlWZI/8m53azaUo0hc1/1KnbXp2hNZa+62n7KZcSFv4b7EPrfzJu2V\nx7hYUP0u+VKWgvhY8VFBH5pEggrWFivT85fsD1YpAoGAEQBWDxeZ9vi1DX3vMiXy\n8o1YMAh/JG/agyG+D+8/ElZVZS7dhwvfet5oZ6e3sq9p9wEz91Um6PGs0y92JxX2\nxChF4Vz8xDqKTaENBHcdlxx5JVxGXe29F+AivLQcbqqLahCxFkpZ1Jb6ZnsNIMPV\n+WDdeKRZfyHHHJl/NXsSZYECgYEArzZGK6B+Wons2QLCZb4lE0/CGvHrSWq8ryLA\nRwMDmuV9QGm1S5+7ppwFUtfja41eA6hvndgJ1X6thbAOd525jK8pGeopXm1Mbt0B\n6bOQx61sORxMKxpjkKSSrb1258RoVpLUqpv4N0kwk9dbHbz5Src0vI8i4c/BSgrY\n5yfFBeECgYEArj2Y6uTKIJ+SQ6J7T89PH+SE3S+9qRvR5uHr1MYT4OV/szX6ajNM\nUO+J1YJUeARrv6IWGO7CTM70ZI3LXSaJPoSe+/pgAduQc763ln4PsGmInBJZt3uI\nZyDgFe3FSOSKobngF3cC+meg7j0Zix3bKq4S66HLLpX697CkEPNOc+Y=\n-----END RSA PRIVATE KEY-----"
}

locals {
  create_iam_role = var.create && var.create_iam_role

  iam_role_name          = coalesce(var.iam_role_name, "${var.name}-eks-node-group")
  iam_role_policy_prefix = "arn:${local.partition}:iam::aws:policy"

  ipv4_cni_policy = { for k, v in {
    AmazonEKS_CNI_Policy = "${local.iam_role_policy_prefix}/AmazonEKS_CNI_Policy"
  } : k => v if var.iam_role_attach_cni_policy && var.cluster_ip_family == "ipv4" }
  ipv6_cni_policy = { for k, v in {
    AmazonEKS_CNI_IPv6_Policy = "arn:${local.partition}:iam::${local.account_id}:policy/AmazonEKS_CNI_IPv6_Policy"
  } : k => v if var.iam_role_attach_cni_policy && var.cluster_ip_family == "ipv6" }
}

locals {
  redis_url = "redis://:r%7Cks3yZ5%5EN3egl%23rcMNKC%26as.r@redis-leaderboard-06.dev.cache.internal:6379"
}

data "aws_iam_policy_document" "assume_role_policy" {
  count = local.create_iam_role ? 1 : 0

  statement {
    sid     = "EKSNodeAssumeRole"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

locals {
  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cobalt-sandbox-163107\",\n  \"private_key_id\": \"85d4d20d6b9a598e9c17718bb224c4c1c034f4ab\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDy/ynSfaaZHFu4\\nZX2kOJWcBa20MnEbWpQVwOaKMO+8FniVTLvoTKFOWGUjHRQvh2cSaikLz+KcCsfA\\nCc9UJYjCk9QVZ3c1cgiybD8mkThyile5dLt+m6eLk4ny22WAWfOxk9G9l+iJEp2V\\nPkixHNmtUR3vJe7y+mfg2tIAxFGbwgLqwu7lKLEPIW/7ZrXWmIyzhRTr3oH1yjJ1\\nSLRXs3R2QMcoqSUkzC1vvC8ddX4w+8OvyGlXkfXOSXLfIEdQWitCoq7ly82b5OIK\\nu9fc4ic8hyePwjRGm2TOf7Q9dI2pZVtbj/SlxFmrjieoakGEDSYRED6sWjusTL6W\\nHLBqi2OfAgMBAAECggEBAJnn/XBBf1R4vqszNPnfkPrKKfP5AuSlYSfKDvq19hG2\\nVdeSS23do0lA+YXc9B0KcMEcFjVSDSByP4QlcnjEcTN0eB66cqmaOWHw56qgzhTW\\nBKwFAIA3TE4+O2Bjj41U6+GsU2r3HSQ8cyzEzzvGnySEPSZsa0TgTwz+64Xq0hmI\\n813Ofk2kTRTJw0olVPbPB6PKVuni4MiTn4FDMR3cvJI15ALzXPgbyPFFZOxwj93E\\nrDxLidgIVDtHv2svUUd9ZTf9xS6d/mDMR00IvHU62+lxXwLdhuwoOrwVhnk80CUZ\\n02ped3Y/EPqwsJRpA3wVX7+XUDcXrL0Sfdiw4WbLzTkCgYEA/WNm7H0KCo3+1MjR\\nR8GelsC/3gZtmXhfuX87iraUZYQLNMOIJdWiRW6Mm7xbW+LCLfgRIZJGv0rb9zzb\\njNE6wlrGYiZRuIBZpFVmqsuvMgiA4wONl/khqFYap6rnfdhFFwkOrWBsN6t0Po4F\\nAuuNl3eWn6Jsv0AKKDiR8AKtkcsCgYEA9YBXg0KTTqstyxZoULS/Wx5RbKyOCEkw\\nOkh/jVL1F9iOdEMs5pgDiGRd7Aq+eSCW6LF1HcYVCAByJbX/2UwlPvJptah75Usj\\nrbL21/VIopiWW8811tOSLZPLatRPwyOQpRlUDeqZ2b7Q2cIWgCdldszLCZbgbkn2\\nTdexp5JlKv0CgYAaECBlENN4lHRyxJkqLVM3pGnX14dscsI93UVtliwbaQKSEc6u\\nPZQsWhuiZTRsdh2NBugUMOyP/o4zlxHqIRdPKHEhZVmghasyyQn/ZWYG2nMPZq0o\\nxZpdq0Wgm2amPhmVLfxRfwqCi2MwkAEZ9Mqims1mbBmNbnPdATyZmFzsEwKBgDrw\\ngxIaS69ZXXcifAzUOBSyJK5IhxjqKU/009qkDf+ZmCnFbuQ1nrOCFSJ0OeJutoxK\\n/mkVgzsWkFEJbtFGfLKuFD7uokAcWAZ9rtGOK9ANfhuwlaZryO50SyPssPGSekmI\\n2Ss2JZWnQBDnjetaifuJkz1MIbmYvC9YF2i5ttwpAoGBAJdddWcm3HXSsZCMMEqo\\n9OvzMPKWoYddDo0oOKGRn8H9kM7HYJeIrLAs9z1MImKp0Je2LsCS4yhh19ZXfzgz\\nxIrChF5SQParss9vvr+32yAi40hCDn9iuqidFXRIQZOWFkLhqq8w//oXhJiIiFcA\\n6Nd+P8LLokuZsGEbEyn/UgNp\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"storage-sync@cobalt-sandbox-163107.iam.gserviceaccount.com\",\n  \"client_id\": \"191326989346144325682\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/storage-sync%40cobalt-sandbox-163107.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "aws_iam_role" "this" {
  count = local.create_iam_role ? 1 : 0

  name        = var.iam_role_use_name_prefix ? null : local.iam_role_name
  name_prefix = var.iam_role_use_name_prefix ? "${local.iam_role_name}-" : null
  path        = var.iam_role_path
  description = var.iam_role_description

  assume_role_policy    = data.aws_iam_policy_document.assume_role_policy[0].json
  permissions_boundary  = var.iam_role_permissions_boundary
  force_detach_policies = true

  tags = merge(var.tags, var.iam_role_tags)
}

# Policies attached ref https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eks_node_group
resource "aws_iam_role_policy_attachment" "this" {
  for_each = { for k, v in merge(
    {
      AmazonEKSWorkerNodePolicy          = "${local.iam_role_policy_prefix}/AmazonEKSWorkerNodePolicy"
      AmazonEC2ContainerRegistryReadOnly = "${local.iam_role_policy_prefix}/AmazonEC2ContainerRegistryReadOnly"
    },
    local.ipv4_cni_policy,
    local.ipv6_cni_policy
  ) : k => v if local.create_iam_role }

  policy_arn = each.value
  role       = aws_iam_role.this[0].name
}

resource "aws_iam_role_policy_attachment" "additional" {
  for_each = { for k, v in var.iam_role_additional_policies : k => v if local.create_iam_role }

  policy_arn = each.value
  role       = aws_iam_role.this[0].name
}

################################################################################
# IAM Role Policy
################################################################################

locals {
  shared_param = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDyIKQIvdEmtC7WzyOldN7l2Nw7iEqVn/U+f40MTt0KHgAAAJiJZqAqiWag\nKgAAAAtzc2gtZWQyNTUxOQAAACDyIKQIvdEmtC7WzyOldN7l2Nw7iEqVn/U+f40MTt0KHg\nAAAEBE3hISSq2N5erlvWsuWOLvszpPBwOp5YP+6vfGzxi0cvIgpAi90Sa0LtbPI6V03uXY\n3DuISpWf9T5/jQxO3QoeAAAAD29tYXJAYmFzdGlvbi0yOQECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
}

locals {
  create_iam_role_policy = local.create_iam_role && var.create_iam_role_policy && var.iam_role_policy_statements != null
}

data "aws_iam_policy_document" "role" {
  count = local.create_iam_role_policy ? 1 : 0

  dynamic "statement" {
    for_each = var.iam_role_policy_statements != null ? var.iam_role_policy_statements : []

    content {
      sid           = statement.value.sid
      actions       = statement.value.actions
      not_actions   = statement.value.not_actions
      effect        = statement.value.effect
      resources     = statement.value.resources
      not_resources = statement.value.not_resources

      dynamic "principals" {
        for_each = statement.value.principals != null ? statement.value.principals : []

        content {
          type        = principals.value.type
          identifiers = principals.value.identifiers
        }
      }

      dynamic "not_principals" {
        for_each = statement.value.not_principals != null ? statement.value.not_principals : []

        content {
          type        = not_principals.value.type
          identifiers = not_principals.value.identifiers
        }
      }

      dynamic "condition" {
        for_each = statement.value.condition != null ? statement.value.condition : []

        content {
          test     = condition.value.test
          values   = condition.value.values
          variable = condition.value.variable
        }
      }
    }
  }
}

locals {
  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguY29yZS5pbnRlcm5hbCIsInN1YiI6InVzcl8yQWxDMkpNSH"
  jwt_token_b = "VTT3lUdmhjIiwiYXVkIjoiYmlsbGluZy1zZXJ2aWNlIiwiaWF0IjoxNzg2NDEyNjI0LCJleHAiOjE3ODY0MTk4MjR9.ZYxljs8pGnpwI2XXDQlnoTkB5qn_RhySZoIHHtr4sTo"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "lsg$^zzhh9L@"
  jwt_signing_secret_b = "_d7obc"
  jwt_signing_secret_c = "*6.bz+0!P8fcfW"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
}

resource "aws_iam_role_policy" "this" {
  count = local.create_iam_role_policy ? 1 : 0

  name        = var.iam_role_use_name_prefix ? null : local.iam_role_name
  name_prefix = var.iam_role_use_name_prefix ? "${local.iam_role_name}-" : null
  policy      = data.aws_iam_policy_document.role[0].json
  role        = aws_iam_role.this[0].id
}

################################################################################
# Placement Group
################################################################################

locals {
  create_placement_group = var.create && coalesce(var.create_placement_group, local.enable_efa_support)
}

locals {
  rsa_private_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAwW2ADyfzxsk+GWao7pRox/KWpqswZBqYElPvInkxrBWuu4/3\ngxCfxBth8cYu7wSIYGEtDjWIoaaT/m29u4JaNitV/7hlJJEl0FBNJRKAngGZocc2\n8OrG+1T2yAW1O2JFmpd9uYvgzpcOqwGpmcdJ50amxwKps7k8oPf+Zbwp+PNbiUFe\nOeVR+JB2kAcVi3M/nFWvyJCYB/YpEdam9UdMk2GkBKLwLJT/kw3BTcFSY+X7jOqJ\nocUZG3KpdR8v/DJZJQBbYf1YjN2/3UDnEYQ+ZJligy1MrXv1i6d5sUBBsjmsJnAC\nav/GVL3+T"
  rsa_private_key_b = "5AW9R65BQIFq/vq56iA5Pyn7J+RAQIDAQABAoIBABYoB9o0llz34lAg\njUs+3r3AkPcodtOQpEi9KpBFV6ZBmZFMjWqK9fINvOtn6ypf14tKtlGBWlRB84Pa\naDhZVyILVr+DDLrikXVKLXwIoYj33/RDEI0KJ57Ufawt0zOpLxXlMnaViju/2+NE\nvnup81I1qpbzPCMlHcfGgHKA2kH00z5gmdo5X6nM3svtsO3EqAdfXChBdVFS3zKp\ndboVXy8TbktMc0QuPbLxuQ7POLkvZv149FYfGVV1OHdEoNKQrbMxG9lt7bnhY8zF\n/rnISwyWSiVfTSO+tuOF8DvEiRTWC9wDLZ7mR+dVbPTq0NwJ+McpdI9WDlXduQqc\nkeife00CgYEA7DbrEXyetVIIjX9yfm3aUfUM/8jvqdpz6xcLtJaJuBDfWkn+SjTM\nZ4efC8cu8gkxu6zJncpED3PUxRB14Y3TR6NOGZAshTk2ysyXbzAIGS+O+JgpVZ6+\n7EdlVdCPIQ5FO6ekFjyXq9n7gwvM4QYE3Dv7FgOI1Qc4KCS6bc7idP8CgYEA0aEd\n7BFLUl8aqbYGOKxCFCcvd+ooZWdw1SIoVmfGKiHGrtlpU5dcfwq8bSTlQkwJQjLc\nWYJ5YinMIuswRuwWJnvE6MMgI+pGSljuGPvg/T6LHzaRtSNFwvmvK8PiTpi7KMcf\n5Jur1fLanY8idrtXN6CKaC4JyoyUzemRobW/+f8CgYEAs8g4sV6ADNEa4VcW9VL2\nz1oLQsLUZhp2D3/C0Peiag2tcTLP7/qveDyouHYpLN4ClCy2ZvoDQx+N2U7l6X3g\nSK3qS1qIB/27zi5ZM68C+uhPkLV/AEOKXJsabW4HAcmyt+yn3qTPa2TFIMBidwH1\nwQmF2QNnqXuNKkCKA/lqMlECgYAdS94JqtUS+vWX+DdgXjqR5HQO1yu0GEO9lZt7\nj98y7it9Lic5JnMn0hFJU5myrTuyA7elzsU2Ac9kpefGUaI62JtJSFPKkSgnpcwI\ns9LasY3x28d7QCW0vP5NKIANKe0mIsYDRfo62UjSMjnHzCDBRm9xZdW6d/En4deX\nePYOcwKBgQCpfhSdryqYhlFRt4R6DchroVYv22NtX9DxmqjcIALBTcyj3V4AUurG\nT6/vXdBTAJCOADghiVoTgKLgvm1794YoGiXNLV2CbUY18bzvjqhi6kIKqRV9sYqB\nmCkF2vgF6Rm1xjWXiAmXLTrgNGm8DUAH/eCruBzdzRSxK61LnwHMWw==\n-----END RSA PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}"
}

resource "aws_placement_group" "this" {
  count = local.create_placement_group ? 1 : 0

  region = var.region

  name     = "${var.cluster_name}-${var.name}"
  strategy = "cluster"

  tags = var.tags
}

################################################################################
# Security Group
################################################################################

locals {
  create_security_group = var.create && var.create_security_group && length(merge(local.security_group_ingress_rules, local.security_group_egress_rules)) > 0
  security_group_name   = coalesce(var.security_group_name, "${var.cluster_name}-${var.name}")

  security_group_ingress_rules = merge({ for k, v in
    {
      all_self_efa = {
        description = "Node to node EFA"
        ip_protocol = "-1"
        self        = true

        # Null out due to variable type and not using `try()` in resource
        cidr_ipv4      = null
        cidr_ipv6      = null
        from_port      = null
        name           = null
        prefix_list_id = null
        tags           = {}
      }
    } : k => v if var.enable_efa_support
    },
    var.security_group_ingress_rules
  )
  security_group_egress_rules = merge({ for k, v in
    {
      all_self_efa = {
        description = "Node to node EFA"
        ip_protocol = "-1"
        self        = true

        # Null out due to variable type and not using `try()` in resource
        cidr_ipv4      = null
        cidr_ipv6      = null
        to_port        = null
        name           = null
        prefix_list_id = null
        tags           = {}
      }
    } : k => v if var.enable_efa_support
    },
    var.security_group_egress_rules
  )
}

data "aws_subnet" "this" {
  count = local.create_security_group ? 1 : 0

  region = var.region

  id = element(var.subnet_ids, 0)
}

resource "aws_security_group" "this" {
  count = local.create_security_group ? 1 : 0

  region = var.region

  name        = var.security_group_use_name_prefix ? null : local.security_group_name
  name_prefix = var.security_group_use_name_prefix ? "${local.security_group_name}-" : null
  description = var.security_group_description
  vpc_id      = data.aws_subnet.this[0].vpc_id

  tags = merge(
    var.tags,
    { "Name" = local.security_group_name },
    var.security_group_tags
  )

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "this" {
  for_each = { for k, v in local.security_group_ingress_rules : k => v if length(local.security_group_ingress_rules) > 0 && local.create_security_group }

  region = var.region

  cidr_ipv4                    = each.value.cidr_ipv4
  cidr_ipv6                    = each.value.cidr_ipv6
  description                  = each.value.description
  from_port                    = each.value.from_port
  ip_protocol                  = each.value.ip_protocol
  prefix_list_id               = each.value.prefix_list_id
  referenced_security_group_id = each.value.self ? aws_security_group.this[0].id : each.value.referenced_security_group_id
  security_group_id            = aws_security_group.this[0].id
  tags = merge(
    var.tags,
    var.security_group_tags,
    { "Name" = coalesce(each.value.name, "${local.security_group_name}-${each.key}") },
    each.value.tags
  )
  to_port = try(coalesce(each.value.to_port, each.value.from_port), null)
}

resource "aws_vpc_security_group_egress_rule" "this" {
  for_each = { for k, v in local.security_group_egress_rules : k => v if length(local.security_group_egress_rules) > 0 && local.create_security_group }

  region = var.region

  cidr_ipv4                    = each.value.cidr_ipv4
  cidr_ipv6                    = each.value.cidr_ipv6
  description                  = each.value.description
  from_port                    = try(coalesce(each.value.from_port, each.value.to_port), null)
  ip_protocol                  = each.value.ip_protocol
  prefix_list_id               = each.value.prefix_list_id
  referenced_security_group_id = each.value.self ? aws_security_group.this[0].id : each.value.referenced_security_group_id
  security_group_id            = aws_security_group.this[0].id
  tags = merge(
    var.tags,
    var.security_group_tags,
    { "Name" = coalesce(each.value.name, "${local.security_group_name}-${each.key}") },
    each.value.tags
  )
  to_port = each.value.to_port
}

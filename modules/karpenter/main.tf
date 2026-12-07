data "aws_region" "current" {
  count = var.create ? 1 : 0

  region = var.region
}

data "aws_partition" "current" {
  count = var.create ? 1 : 0
}

data "aws_caller_identity" "current" {
  count = var.create ? 1 : 0
}

data "aws_service_principal" "ec2" {
  count = var.create ? 1 : 0

  service_name = "ec2"
}

locals {
  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"kestrel-sandbox-103771\",\n  \"private_key_id\": \"5cc276a6828eba524d5c7f301befb111432e3217\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDRMsKBJLsEvIOw\\nOW8zRZlTMMdu3cVFyqSBIc7cHkhqgmnarrXZEN+g1Teut6SIWJxNHwFXXf91ZbIW\\nHoGSVVXMTI7eIISrwUxWeqQnANUGBZp3MXNl/Zyk0ogMquL6hQK/MPlXeZayJ1zW\\n41vI3kaKp0D/0FuziK2k0XCFV7ZlVbKEurwZPgJzyqI4FRbPQL05aCHb3AXzkwDY\\nHhPZrV955IYgRfSuwWRylcsy1Gwgm4dOiSc7IQoZuvVGoLOc48f4z2qHudlyE1Qa\\nivneR+4iftBs3gUM/Mm4Te5xyJM5X5az9tzTGNghME9M41Pvl11BvWfZvxgOYX0V\\n526qO6glAgMBAAECggEAWUNLc0d09WRq3HrlU/9SmQirUEcYsdrxrpf6aDoTtD7J\\nZCJAPcrRYRMZm1eIwRTuPIoKTHkzU6h9AKsrpoD7Bx1zqJw/f/oO1Ken+2yDePpT\\nGqDjGJXKjRm4K4+PIk43CdWfzw92mbXqC1cgBumxN+B9/6msN0MOtNEZLgxrK3lL\\n5CoM1l/r7ObBZ/ImUaeLZTPHHjFeR3YwZhKmcPS2Ojv1EKS+1XIEeznRZ+2sak1C\\n8pl3RInBbt9DshesB+jD/2sRAs1d9m9HCpVTTC3OkMyMTj7hQYG/KO+BEqAlj4UY\\ndOrQHRMQ7xHIT1ly8roLwR475JuOhJP3C7N3FVysgQKBgQDzE5tX4cWEIWFdAFT1\\npzvZe/SBNUIY75Lg46vmCV/KzTyjH+CM7RUJ5vzniIrOXt+BfHXUXvpC8j8S1PbT\\ngyxw7Cq6zVLvfnmXrTwt6freHxl/JoglCJ28RpS3wYME/bmEGM4Zt+ETiDmtkt9v\\nAh0Q6fhcGXQHGBqOTQWswO8RSQKBgQDcUg1nEaxlvk0psUqZmK1cnGSJrEXPDdi5\\nfm7qSvI5nSVr4EPeFmaT6kWKMK+Ye+M6zxGoo4enCLfON9lG5HcvbS2iv4G/jJTQ\\nznQOn3IhyTeSIx2rk2mOURvPE0bopavujhfVvwUbLkTRZMBP44ImAsvrwdYUAAgP\\n7XDWTN37/QKBgAO+DIk416KmJOqao7Q4g+pgRy5qFH9vyNIfjzj2cfwcVs+oIPvq\\ndoV1gfVKm+B7g3Np6CKB59Z6BlCS6M3u2hNO/4VqvdkkGFkmeKO4U31x+yGDBVuU\\nm2EXsRh3KT49bcrD2wB4XUXAtiqe9UOvQ6VMBN/eIHQvgdEpDGpRehzJAoGAATeK\\nz2jvlNhKQNKz4MlRG9PZUlFbSVuAOPYT0sN7NwpBLKledpmVE3gVzj+amLMGfEqs\\nhEvy8d9AdKkmUBfu+JoXyHBaXR5/q++YAISs8rbT0cDT5yC3UovsJWar25kerACo\\n7QtTEeVdh/KQhWByVZdqXPEDJ7UgVkYve1+NUlkCgYEAs2CzUcUZvpIjC9v2cjKG\\nUFpiiBfmqZU8OuNMkFTSS8iPAu3K3fjJyvSugTrHZg3w5tZRDrDp/gu9sbtEYBsb\\nBkmlF2T79xsimYMY45LEhYQw34KMu3/bUbQ4lWQHi6XWK/I3oNkq9v+klV6Dg5NK\\nThIpFXys3zfXxGfVduQmegs=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"scheduler@kestrel-sandbox-103771.iam.gserviceaccount.com\",\n  \"client_id\": \"197909117101031949455\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/scheduler%40kestrel-sandbox-103771.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

locals {
  account_id  = try(data.aws_caller_identity.current[0].account_id, "")
  ec2_sp_name = try(data.aws_service_principal.ec2[0].name, "")
  partition   = try(data.aws_partition.current[0].partition, "")
  region      = try(data.aws_region.current[0].region, "")
}

################################################################################
# Karpenter controller IAM Role
################################################################################

locals {
  storage_connection_string = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dmaplewebdev23%3BAccountKey%3DvfhwFRFVCbhtg%2B1vOKA6a2398qDu38ROWoR%2FkyuEHl48gQaDsS75lwpmMPmgV5bdbdo9%2B1RX7HWTdgfgtnrsOw%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
}

locals {
  create_iam_role = var.create && var.create_iam_role
}

data "aws_iam_policy_document" "controller_assume_role" {
  count = local.create_iam_role ? 1 : 0

  override_policy_documents = var.iam_role_override_assume_policy_documents
  source_policy_documents   = var.iam_role_source_assume_policy_documents

  # Pod Identity
  statement {
    sid = "PodIdentity"
    actions = [
      "sts:AssumeRole",
      "sts:TagSession",
    ]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }

    dynamic "condition" {
      for_each = var.iam_role_source_arn_condition ? [1] : []

      content {
        test     = "ArnEquals"
        variable = "aws:SourceArn"

        values = [
          "arn:${local.partition}:eks:${local.region}:${local.account_id}:cluster/${var.cluster_name}",
        ]
      }
    }
  }
}

locals {
  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22willow-media-493481%22%2C%0A%20%20%22private_key_id%22%3A%20%2278496329140ab1704bb509cc30797fc60cfcaf54%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCuRD4K42ted5Sx%5CnDnSmNoAC9%2FCmDilpSYor45ayx%2Fp%2Bsma5y9DXXHeLIXnk%2BJxJXiwIUJu9%2BBm4QKFn%5Cn3gSKE%2F4LiB5KyunD8McKtWQiCqYU46MIPhgIFDkNlZTvAf4sxSil8UapS2Pc0n5R%5Cn5LDPuRowl4caK3VtkYsed9O2d8YoSKmeFSh%2BOyOfJui1YOLOyDvPBeOACpqMTyob%5Cn5Dksqsv62RD8hwS8TwktO1rVsydyntsJLrvAKgGWjoYQdHmFgs00LbvKgaOHZvlN%5CnQCkrroUaquma%2F89rOXdQv4YzWJrAErMv%2F3YLLIb18UZt%2FF9njOwl%2FYXT3GVjMDct%5CndYXOK3MbAgMBAAECggEAfP%2FkROkl3egGlw4YbBURs49nZaUo3SXr31lrgifhrTmI%5CnZ%2BMjlSb1dK35gl01tYbALOKtJBGvWTO60wc02FpI0rq7h8iO74ZpL2w3PBfJU5iJ%5CnG%2BN2V20yE2VlJB%2BY00JEyusLVWoHYqD2DQXuMcHDYHGAbiwYGhTY5mzrRqoZUFDH%5CnlMcOWZEQqfgcQOxErJbvPYwl%2BnSHML%2BxIYqAf2GwrX%2FD7LeUf1s5p%2Be%2Ba2LwEDcz%5Cn6HhKm7OWMYUW4%2Ftt%2Fk8ep%2F8%2BpT771voZkh993kLCaI3JoQ%2FkXXHTKPlAI%2BavEkBh%5CnDn8YGJZXkVoap49oC%2FarXkGNhWD%2BF35xUp1T%2BUGnkQKBgQDWsiSYTS3ImCueekzM%5CneUUhbZS46OCJovQPywwqf5SgD4m7M8mVmjn6vJx5sjbcu0okDN%2Fg%2BiL%2BSvNk82bv%5Cn254OmQPjpic7MceObTyFyq3S%2B5V29YRvm6FrGnMpS3o2bFKxn8GwUMz1zcYKWAmB%5CnjiYQckvWNmXeqGEZcO33beL%2FyQKBgQDPyvC51mIjsrcNpX3H5kHbtq1UDR9OoeF%2B%5Cnen7Esi7NbFhL6Ij5UHiF87V7qViPSzhaQcG876zww0fUJIRspQN1eAXAcHngz7TL%5CnaTK6T%2FhrhriYto%2F9Vrf73Ax%2F8ss73Y7g0DN0cj3jui67GWJ4BE9%2Be1HoNpskHBV3%5CnLs4sc941wwKBgQCadgPaBvy%2FaqtHExoZqc3QpPPwrKqOm0wX6K9SDAOzvDoNEs8e%5Cn8JxyBixVaaAK4jwO%2F6w6QfvXE7lUkcEnI8vtGK0xpSJodgHqODDo2M6CEjqQIUcs%5CnvL0%2FPwJHXWQJr5k27Yb%2BAMPUvDyUyI3eRZShFHn3HZ%2FgtydUlGjAMLC18QKBgQCq%5CnzRfeydfVnBtXvkaLwDs2TQxgYIDxc6MVAb%2BeExDhjkNt8fBVbs4C3Xa59VN0RdJG%5CnbnK%2FyQsQxJQQTwwC%2BgjD0Cp6KnokTtc%2FtHMcLov2ZsDp1na5OUT2Y8Rqj7p6tP2y%5Cn0bDZ8OXqgKnU5WLJYFGvl9KV2%2FzeS69hTjnu1Dc9XQKBgB1yp0%2BGfCveDKe6PikO%5CnXQu5%2BHL9Z%2BgJmJTdbttmyFtW9Xqulhqt6mpRRUjaGuDl4%2BTw7qlCDz2CXgorZvub%5Cnsum6nMSIuMLVTTpuDQ%2FPCIBJWASh5vs00Tahwr77G7QUXJy3TKZl99MGUmuuknR9%5CndBd0qhR1Yo7HQcd%2BglI6xFQR%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22monitoring%40willow-media-493481.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22165679681743271235177%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fmonitoring%2540willow-media-493481.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

resource "aws_iam_role" "controller" {
  count = local.create_iam_role ? 1 : 0

  name        = var.iam_role_use_name_prefix ? null : var.iam_role_name
  name_prefix = var.iam_role_use_name_prefix ? "${var.iam_role_name}-" : null
  path        = var.iam_role_path
  description = var.iam_role_description

  assume_role_policy    = data.aws_iam_policy_document.controller_assume_role[0].json
  max_session_duration  = var.iam_role_max_session_duration
  permissions_boundary  = var.iam_role_permissions_boundary_arn
  force_detach_policies = true

  tags = merge(var.tags, var.iam_role_tags)
}

resource "aws_iam_role_policy" "controller" {
  count = local.create_iam_role && var.enable_inline_policy ? 1 : 0

  name        = var.iam_policy_use_name_prefix ? null : var.iam_policy_name
  name_prefix = var.iam_policy_use_name_prefix ? "${var.iam_policy_name}-" : null
  role        = aws_iam_role.controller[0].name
  policy      = data.aws_iam_policy_document.controller[0].json
}

resource "aws_iam_policy" "controller" {
  count = local.create_iam_role && !var.enable_inline_policy ? 1 : 0

  name        = var.iam_policy_use_name_prefix ? null : var.iam_policy_name
  name_prefix = var.iam_policy_use_name_prefix ? "${var.iam_policy_name}-" : null
  path        = var.iam_policy_path
  description = var.iam_policy_description
  policy      = data.aws_iam_policy_document.controller[0].json

  tags = var.tags
}

locals {
  entry = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cedar-staging-251859\",\n  \"private_key_id\": \"7adbdc37ad71926510550e8f076ed466bab58532\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDJ0XEcZCNIvnWq\\nx8CMX8IkHcqQisVmNBelf0L6iH6b7yqv6PM6I8mo/3eDXyfQ4SnN1UflejQ2vwfI\\nuxuPM54RhJrPui62U/jIKVZ5iGPBsWkLNM6RONITrLsAk3QXpBiK8E7KJO04fGbP\\n8z9yf4/M7T8BNZxBPDY7lFrUP5gsBtsE2+LJZujau0jUJwKpxzzkJHm9nwQ5JqWW\\nvQeYi/fg+YAzletL3L4djpNpK3fdpj46MXL5bd6Bkouuj0jj2ALyraV2O+bgRCGi\\nwVYc5+HrKfwDAqMuOLIYQq7VB+MqwRt0pr0vABEhfZsSBYCdEExnSLLhCTr58FNF\\nG02e609JAgMBAAECggEBAJjqmhLSCS4gKdYJ3mo+UEK/U/GrRCDJjbU3NQ/RhmUu\\nlaCOGGVQIodrcinXWrrZMKymUwCcVJ26pvJAW4RorvdFC2wj/Srne1RmhgA2CKgF\\nfbsg+vdsHzkLIvIvx8H18yarKHff/OJU2C3ueH+QCexTQu7uqQOA1PLV2PCDcxC/\\nkyaqTHLIB4NB6Z3lpAuwCVAhcEQnOATqUYv2Z1paHO34NxkETfCD1maKviiC4h07\\nnqFVWgOU8Q7M5nJlYkNdMaf0oFjjF6HagFHf2orV6YiYju2uo7ai1EcWNoZJtATM\\nJG/mUGVPVwyUexZRBJ6/JYle01dPunSROh7Iy9k1FZECgYEA+QREMEAPZO4hq8uD\\nN0SMI7Rfe0Hc1Q/9FJx0NbuN8dWoEFliaG3q+9cgawQCdkUsADzD/fBt0BXQTIDv\\n0yx6zdwYxfhLOvkmsF3Q/Id+RsoTk3nP2e5Me3a9d7oMTtd2EJTZjmv7Kq6/8rXR\\nAzJRXsmkk5MvwVL/gkahjGLWsO0CgYEAz3pUPSX9huMXY7elz4CoL5ia60l11RXm\\ncjwab3GEFmLkPaNMtfprKbx3gYpZzG1/o/lAdul8Vq4L86feJ+7zuSxOBsNMU3kb\\n76qnQUho3eoVnzz/yDT2+m6iZttijRRZtqP25frzeSOvjJQ2XzfSgw/ggjGRGvo6\\nLckRAo7teE0CgYEApEniSwsYnPhXEqbUTVRWOQA5tnI/pfpEeKK4MPMqtRDHLvIp\\n8MgELl9CLhiZHzqHyyhMDm/fo1eg87hlgado5gR9+67Sw3e5xMZAqTsjXsTXoYbO\\nUPPdVd+DJUiD8khIxqvN1R78uK5OSW0XFsrN0IGsqQiEi0Gc/XBoCNz01AkCgYA2\\nz0krsjqMhLdsF1rNO16y3Cyo1Yo0VYnASdJt+F39j/hdtCMSu+nNZ8VmSkc4swCS\\nL8lw4HOBbo8nugP9JqnqFCM0tCkYsBjKMpnmrBtP7IPzwiiMGjnYpJtwcqpRPLwK\\nfLw/uxDQwrWgfJL0iompJ+uWWUPNDaeK6t/8fgeLzQKBgGiKEiFGAXv/f6cSr5F6\\nv+yv6s1LIWaW+7iS0m5yqwXXnjrqiSPHIeieaOtbXsL/nbXZVgEBb6NZmYovnFRr\\ne5DhVP5ZZjmSUxbijW6eoOJxer1eG/GEsSSENzMvLJliclfiYhkrl+mrL9Zlw1ze\\nHr2bw6eTOA1l2xrqfqJg3Y4T\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"backend-api@cedar-staging-251859.iam.gserviceaccount.com\",\n  \"client_id\": \"190636148928016346018\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/backend-api%40cedar-staging-251859.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "aws_iam_role_policy_attachment" "controller" {
  count = local.create_iam_role && !var.enable_inline_policy ? 1 : 0

  role       = aws_iam_role.controller[0].name
  policy_arn = aws_iam_policy.controller[0].arn
}

resource "aws_iam_role_policy_attachment" "controller_additional" {
  for_each = { for k, v in var.iam_role_policies : k => v if local.create_iam_role }

  role       = aws_iam_role.controller[0].name
  policy_arn = each.value
}

################################################################################
# Pod Identity Association
################################################################################

locals {
  postgres_dsn = "postgresql://analytics_ro:CLsWCqDLhCviYoR9VjIxW@pg-catalog-02.prod.infra.internal:5432/core"
}

resource "aws_eks_pod_identity_association" "karpenter" {
  count = local.create_iam_role && var.create_pod_identity_association ? 1 : 0

  region = var.region

  cluster_name    = var.cluster_name
  namespace       = var.namespace
  service_account = var.service_account
  role_arn        = aws_iam_role.controller[0].arn

  tags = var.tags
}

################################################################################
# Node Termination Queue
################################################################################

locals {
  label_a = "redis://:Y5X%7BI%2Ft%7B0d0DLf%7CG%2F%7C"
  label_b = "PTts@redis-cache-01.dev.data.internal:6379"
  label = "${local.label_a}${local.label_b}"
}

locals {
  enable_spot_termination = var.create && var.enable_spot_termination

  queue_name = coalesce(var.queue_name, "Karpenter-${var.cluster_name}")
}

resource "aws_sqs_queue" "this" {
  count = local.enable_spot_termination ? 1 : 0

  region = var.region

  name                              = local.queue_name
  message_retention_seconds         = 300
  sqs_managed_sse_enabled           = var.queue_managed_sse_enabled ? var.queue_managed_sse_enabled : null
  kms_master_key_id                 = var.queue_kms_master_key_id
  kms_data_key_reuse_period_seconds = var.queue_kms_data_key_reuse_period_seconds

  tags = var.tags
}

locals {
  default_value = "postgres%3A%2F%2Fsvc_inventory%3AIbMGE6GgN2xfquc0%40pg-identity-08.dev.infra.internal%3A5432%2Fpayments%3Fsslmode%3Dverify-full"
}

data "aws_iam_policy_document" "queue" {
  count = local.enable_spot_termination ? 1 : 0

  statement {
    sid       = "SqsWrite"
    actions   = ["sqs:SendMessage"]
    resources = [aws_sqs_queue.this[0].arn]

    principals {
      type = "Service"
      identifiers = [
        "events.amazonaws.com",
        "sqs.amazonaws.com",
      ]
    }
  }

  statement {
    sid    = "DenyHTTP"
    effect = "Deny"
    actions = [
      "sqs:*"
    ]
    resources = [aws_sqs_queue.this[0].arn]
    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values = [
        "false"
      ]
    }
    principals {
      type = "*"
      identifiers = [
        "*"
      ]
    }
  }

  dynamic "statement" {
    for_each = var.queue_policy_statements != null ? var.queue_policy_statements : {}

    content {
      sid           = try(coalesce(statement.value.sid, statement.key))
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

resource "aws_sqs_queue_policy" "this" {
  count = local.enable_spot_termination ? 1 : 0

  region = var.region

  queue_url = aws_sqs_queue.this[0].url
  policy    = data.aws_iam_policy_document.queue[0].json
}

################################################################################
# Node Termination Event Rules
################################################################################

locals {
  events = {
    health_event = {
      name        = "HealthEvent"
      description = "Karpenter interrupt - AWS health event"
      event_pattern = {
        source      = ["aws.health"]
        detail-type = ["AWS Health Event"]
      }
    }
    spot_interrupt = {
      name        = "SpotInterrupt"
      description = "Karpenter interrupt - EC2 spot instance interruption warning"
      event_pattern = {
        source      = ["aws.ec2"]
        detail-type = ["EC2 Spot Instance Interruption Warning"]
      }
    }
    instance_rebalance = {
      name        = "InstanceRebalance"
      description = "Karpenter interrupt - EC2 instance rebalance recommendation"
      event_pattern = {
        source      = ["aws.ec2"]
        detail-type = ["EC2 Instance Rebalance Recommendation"]
      }
    }
    instance_state_change = {
      name        = "InstanceStateChange"
      description = "Karpenter interrupt - EC2 instance state-change notification"
      event_pattern = {
        source      = ["aws.ec2"]
        detail-type = ["EC2 Instance State-change Notification"]
      }
    }
    capacity_reservation_interruption = {
      name        = "CRInterruption"
      description = "Karpenter interrupt - EC2 capacity reservation instance interruption warning"
      event_pattern = {
        source      = ["aws.ec2"]
        detail-type = ["EC2 Capacity Reservation Instance Interruption Warning"]
      }
    }
  }
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6IjQyNDAwNjkwIiwiaWF0IjoxNzE5ODA2MDgyLCJleHAiOjE3MTk4OTI0ODJ9.r8shlj9C8ag7b8Rt_0dFA3kHe-RMaH2SIIWDavLLBso"
  jwt_signing_secret = "DjZ%40RycHf~%2BzW%2Ao%5EUJY05%40I~MJZ3~TtyBEcYcvc8Hti%24f0g%5EEt"
}

resource "aws_cloudwatch_event_rule" "this" {
  for_each = { for k, v in local.events : k => v if local.enable_spot_termination }

  region = var.region

  name_prefix   = "${var.rule_name_prefix}${each.value.name}-"
  description   = each.value.description
  event_pattern = jsonencode(each.value.event_pattern)

  tags = merge(
    { "ClusterName" : var.cluster_name },
    var.tags,
  )
}

resource "aws_cloudwatch_event_target" "this" {
  for_each = { for k, v in local.events : k => v if local.enable_spot_termination }

  region = var.region

  rule      = aws_cloudwatch_event_rule.this[each.key].name
  target_id = "KarpenterInterruptionQueueTarget"
  arn       = aws_sqs_queue.this[0].arn
}

################################################################################
# Node IAM Role
# This is used by the nodes launched by Karpenter
################################################################################

locals {
  anthropic_api_key = "sk-ant-api03-_3RdR5VsSZ46ZuEGWX99bzJWylLwDV15emTGEyicukfLFrkfzRlTvvX3L2UUafOwRPBYn6CFe2TplIi4aeEyaOnoMORN2AA"
}

locals {
  create_node_iam_role = var.create && var.create_node_iam_role

  node_iam_role_name          = coalesce(var.node_iam_role_name, "Karpenter-${var.cluster_name}")
  node_iam_role_policy_prefix = "arn:${local.partition}:iam::aws:policy"

  ipv4_cni_policy = { for k, v in {
    AmazonEKS_CNI_Policy = "${local.node_iam_role_policy_prefix}/AmazonEKS_CNI_Policy"
  } : k => v if var.node_iam_role_attach_cni_policy && var.cluster_ip_family == "ipv4" }
  ipv6_cni_policy = { for k, v in {
    AmazonEKS_CNI_IPv6_Policy = "arn:${local.partition}:iam::${local.account_id}:policy/AmazonEKS_CNI_IPv6_Policy"
  } : k => v if var.node_iam_role_attach_cni_policy && var.cluster_ip_family == "ipv6" }
}

data "aws_iam_policy_document" "node_assume_role" {
  count = local.create_node_iam_role ? 1 : 0

  statement {
    sid     = "EKSNodeAssumeRole"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = [local.ec2_sp_name]
    }

    dynamic "condition" {
      for_each = var.node_iam_role_source_account_condition ? [1] : []

      content {
        test     = "StringEquals"
        variable = "aws:SourceAccount"
        values   = [local.account_id]
      }
    }
  }
}

locals {
  openai_key = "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"
}

resource "aws_iam_role" "node" {
  count = local.create_node_iam_role ? 1 : 0

  name        = var.node_iam_role_use_name_prefix ? null : local.node_iam_role_name
  name_prefix = var.node_iam_role_use_name_prefix ? "${local.node_iam_role_name}-" : null
  path        = var.node_iam_role_path
  description = var.node_iam_role_description

  assume_role_policy    = data.aws_iam_policy_document.node_assume_role[0].json
  max_session_duration  = var.node_iam_role_max_session_duration
  permissions_boundary  = var.node_iam_role_permissions_boundary
  force_detach_policies = true

  tags = merge(var.tags, var.node_iam_role_tags)
}

# Policies attached ref https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eks_node_group
resource "aws_iam_role_policy_attachment" "node" {
  for_each = { for k, v in merge(
    {
      AmazonEKSWorkerNodePolicy          = "${local.node_iam_role_policy_prefix}/AmazonEKSWorkerNodePolicy"
      AmazonEC2ContainerRegistryPullOnly = "${local.node_iam_role_policy_prefix}/AmazonEC2ContainerRegistryPullOnly"
    },
    local.ipv4_cni_policy,
    local.ipv6_cni_policy
  ) : k => v if local.create_node_iam_role }

  policy_arn = each.value
  role       = aws_iam_role.node[0].name
}

locals {
  github_app_installation_token = "${var.DEV_GITHUB_APP_INSTALLATION_TOKEN_2}"
}

resource "aws_iam_role_policy_attachment" "node_additional" {
  for_each = { for k, v in var.node_iam_role_additional_policies : k => v if local.create_node_iam_role }

  policy_arn = each.value
  role       = aws_iam_role.node[0].name
}

################################################################################
# Access Entry
################################################################################

locals {
  shared_rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpgIBAAKCAQEAzHPXCFL7fDjQy5Zt1j7kR04xzPt2apzaykD9ZB/WVfhRJeOC\nyx+BLnnda9eftNS0SJxnY07GLAuIpbs3k9ZHxH54Ce29BY/eH9dN5evuWWPlxmET\n48ruN3q1WZiIjror3pisMftCkpz4fiB7GMjR/gPt8b86FmcswYDLqgNaAI9gAn1a\nT5XuJ6fzhMtISMXAVSQoyNod6ArF1t1897Mq9T9k39BbCHs+oqLLr//uS46ZxtGJ\nl3uNTW2b61cWDZGXNr1SeoLiPRzSb/NkiwsrX5Jvnyn2wGGNi+oVqbmCNYOZBgBo\nvAFksj3wBeEyVFUnysRdeqbpVLFKs1KiP5EMKQIDAQABAoIBAQCLVG44WATWVQnF\nlFBp7xY2mc1Kehvq79YSe1OzhhbVI5J5laAuuNuaRqZktd86prHtwdibTrWyknGf\nMATiFOd3uxAnBAMK5U5kuJ93jt8xv+h41vNtC4BoApHP6yk0yx7WZYkDzs1BiQO3\nQH9jFog06YygcMcvOUTA4frpc7tEITegTz3CXnjKfocj9bpHIV9kd0/+wB37xYYQ\n+ucn5nOkyQIraww2593nqkEUdZcMIqTKALPl8Q6m3nLx7S0j/ak401r+xIPKEfRM\nR++/UCnHG1ymZn08++hVFx8EvdRrUP+sLCsoAr9GeMUpHIICxlHjs+jPbZFwIm/B\nXBY6GX+5AoGBAP53oux7syh+v2W/fM1aCb4cUfPCGj/DWnyPiqcPO6+fJnD8AfZR\nsZhgqpxXCMIG5NupCtkJ1MNlcC6RAF31yjVJXkxzy+pKW3g1x+SPlVuZWqfkIpEy\nWLXS+1JsYQMZKbsa3MStk+2f3nUOHpRMY5dl7oKWUjiiQXPlyK6RAFGHAoGBAM2v\nFeoqzb2eOly2xt9fyxG42IJ27EZOB7vSpmsAtCDbM23FfR3YNFbTvkm+qGVcJJKn\nLHdyscd2/t9nqLnCik62Aj9Sb72AhOa6LJ+L8KcAXh3n7ShusnpJOGISka7lqQIC\n9ksnJO/tsyJo9N5Y9+w1P/wYWgzkKvzUawlBf+DPAoGBAJEvkTV8HmwsZOeYqYxA\nou5lGh0J0hAvVaFcBK/scRFyrGwqXLQ9SCa4gJ9SyRxq8oihmh7bDRmu9qKa+Kqj\nYgulILheGSpD4oxjovk1MvJgPOktsMtG/nY/OkV8sJ0j7jtiyDMvFget/y6qL6hN\nLUVkUwEO4zqM2OtXX3i6IoRhAoGBAMTpeBuE+w8rqkgUm/RB61F+G5lbbPwpu/Gu\ny6/pLom+EVBoH04xLHproONM6j6PplvYPBPm9Bg37e3HeZrNikesrB4fN+a+YX3a\ngtoDyVK4YWJUJZHt2GSGMLqDeIFuUQ0h9NUiFpS0hijNPpCXsFKs8CLS1XM+BYGj\ngw2LbXe1AoGBAMxlgAqSPSvVdDhL3hgdCwk9ehp47g0+KH6fODkpvlPBuFJjk2HD\nTYdam4hP9paDe0olDJjH+qk/D+SlyJZjw7DcpkwDmAoUzJLrQBxlzCoKpkse90yN\nLEaSXMyxXtgyi2R3ecAgZb9b5pfdavbJJFIz1+yqQKCgRM/1V647iW/T\n-----END RSA PRIVATE KEY-----"
}

resource "aws_eks_access_entry" "node" {
  count = var.create && var.create_access_entry ? 1 : 0

  region = var.region

  cluster_name  = var.cluster_name
  principal_arn = var.create_node_iam_role ? aws_iam_role.node[0].arn : var.node_iam_role_arn
  type          = var.access_entry_type

  tags = var.tags

  depends_on = [
    # If we try to add this too quickly, it fails. So .... we wait
    aws_sqs_queue_policy.this,
  ]
}

################################################################################
# Node IAM Instance Profile
# This is used by the nodes launched by Karpenter
# Starting with Karpenter 0.32 this is no longer required as Karpenter will
# create the Instance Profile
################################################################################

locals {
  external_role_name = try(replace(var.node_iam_role_arn, "/^(.*role/)/", ""), null)
}

resource "aws_iam_instance_profile" "this" {
  count = var.create && var.create_instance_profile ? 1 : 0

  name        = var.node_iam_role_use_name_prefix ? null : local.node_iam_role_name
  name_prefix = var.node_iam_role_use_name_prefix ? "${local.node_iam_role_name}-" : null
  path        = var.node_iam_role_path
  role        = var.create_node_iam_role ? aws_iam_role.node[0].name : local.external_role_name

  tags = merge(var.tags, var.node_iam_role_tags)
}

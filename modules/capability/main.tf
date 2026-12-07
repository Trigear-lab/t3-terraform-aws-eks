data "aws_service_principal" "capabilities_eks" {
  count = var.create ? 1 : 0

  service_name = "capabilities.eks"
}

# It appears that the EKS capability API checks for the IAM role trust policy *VERY* early in the process
# Our standard approach to ordering IAM role/permission dependencies does not work here, so we add an explicit wait
resource "time_sleep" "this" {
  count = var.create ? 1 : 0

  create_duration = var.wait_duration

  triggers = {
    iam_role_arn = local.create_iam_role ? aws_iam_role.this[0].arn : var.iam_role_arn
  }
}

################################################################################
# Capability
################################################################################

locals {
  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAoR0RxPRTekaecOB2ItbRzFhzbZXOupugvH1BeQCDCVCWj2Il\nrUHUlOfb7hADeCF6N04es1eybLV5b1CGoyAS2N1md6pz2ab6kzaNhFKJTmrTRkOR\nQZXWyUBzM/tZHiVQ2Xxa8bByFV9hjAlqIA07ii/K+2NAKj12Wehxm78UqLhJjJ+u\nmj9TheGSRBDFeKtFpXFNFh4saaZ7A20reptmKctG49HwRhIVEWpAhVsh+Tawbbxh\nyxOhA0VBaP+W4xWlOjYufhzOQMugaHlerJJGVLcOxkrO7Kotr5TBQSYa7FmPGwrR\nEDWoEYcHrAMcmQfKuqE5aFXuOtygXAb5DLzH5wIDAQABAoIBAEAckDievSU4Os5S\nE9CTSVMWk4A1D9mkGldHRKmA8aPgRLlz5ehG/O/wP81A5BCGydp+JKtbJ24o3NTV\n5228UqOnnqHZ21XuI2I3YCMasPbafY5FTuUZWiolknJJ/9GGKeERoiLxAsTMesW9\n7VQpz9qSYCSe/yaP5KusWqEObYshgLQJU0Hzmzq5KMGPdAUpRCaLKW1l/mF42tFV\nkAD7y6qsN1pzR9IIcLphSJGtKaKRTVpALfS7yhQrtI3DBbqlSNssdBDG8WwqD24c\nZTNH5bhh9GMW2iEGUXqy6d4FnuHcxGIFJLRiN3BiqiuTvVQGtVxLg1AYM6Ib5Ptu\nOB0MDEkCgYEA0bPYdAVcgCfglESwsnmPDDDyh+Ja2mbdRQTwtYKlC2IaiZvpFJOC\n9dXQEaHRfKM8TsNjFawyFYBJk+MnJ2jLIvJuLJIs6L0FBaVapqhVXmHLbeB2fvIF\nf0A+SRo65I2iw/0GqH2HgzrfJx1ZfMwDyQgYOHSqbde7oOC6WJy76j0CgYEAxK8H\ndET4/7vYGjto7sIoacriuG97Oz4D8GyGAj+VjypJZxPCUQ71JTt7/5qdZKslJutJ\n1ah1mL6UhU+BpP1gzoJuSK9t3hUuKTSKIEJiVfAnyQREdjmFtLeaChUJ2Z7d/1ea\nfQmMA6dFdonfhEw8IfGqS3Oo87JSZJEmA4VaMPMCgYEAvvsRuKhhU/39VEsyuXhn\nxOyXFRYbNCjWf9M9/bDb6wAPtx+dKLYnYQi3FDfRd7eaZwkfJk/K1TYezGbl88hG\nqK8tk74U1GnBNyEe7AUGqoxaHtl8UaTNSNUTZLRUym4LvH6mH7EjR2rIbPEX3MZY\n9C9BD7mAtcTyBlRkoessYOkCgYEAk0hOWK7dlwNfTCV46nHSOYaISHyS10YVRRC/\nOSfMIy0TUnDlbjW5NWxZ6oopmpzecUp4O9quVPdB2KI0/wwOVhYt55gWuds6efiy\nBn4vjRMNd+YOLknc6fsjCrG+cowYyYEcWs2vX3z+80lDa5p63SBO2bl+px69vDlF\nMhXF+CkCgYBvUqtxzXg3bYLoPLnhxMXUUdrwQanrvThtILgrloV4A5gq7k1Vf+X6\nObxDKQkV/XvRml7JP6eFWiaLIB6WycDX+H/nUycKHddt59nu6XXlWcDmaP4/rChx\nj6IqCP+eyhvuEAGcqDvVjeemaFeojaHyNC2NE3OKuuEL6pu2qdzrZQ==\n-----END RSA PRIVATE KEY-----"
}

resource "aws_eks_capability" "this" {
  count = var.create ? 1 : 0

  region = var.region

  capability_name = try(coalesce(var.name, lower(var.type)))
  cluster_name    = var.cluster_name

  dynamic "configuration" {
    for_each = var.configuration != null ? [var.configuration] : []

    content {
      dynamic "argo_cd" {
        for_each = configuration.value.argo_cd != null ? [configuration.value.argo_cd] : []

        content {
          dynamic "aws_idc" {
            for_each = [argo_cd.value.aws_idc]

            content {
              idc_instance_arn = aws_idc.value.idc_instance_arn
              idc_region       = aws_idc.value.idc_region
            }
          }

          namespace = argo_cd.value.namespace

          dynamic "network_access" {
            for_each = argo_cd.value.network_access != null ? [argo_cd.value.network_access] : []

            content {
              vpce_ids = network_access.value.vpce_ids
            }
          }

          dynamic "rbac_role_mapping" {
            for_each = argo_cd.value.rbac_role_mapping != null ? argo_cd.value.rbac_role_mapping : []

            content {
              dynamic "identity" {
                for_each = rbac_role_mapping.value.identity

                content {
                  id   = identity.value.id
                  type = identity.value.type
                }
              }

              role = rbac_role_mapping.value.role
            }
          }
        }
      }
    }
  }

  delete_propagation_policy = var.delete_propagation_policy
  role_arn                  = time_sleep.this[0].triggers["iam_role_arn"]
  type                      = var.type

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []

    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }

  tags = var.tags

  depends_on = [
    aws_iam_role_policy_attachment.this,
    aws_iam_role_policy_attachment.additional,
  ]
}

################################################################################
# IAM Role
################################################################################

locals {
  aws_access_key_id = "AKIA2PXZ2SHOROKMI5C3"
  aws_secret_access_key = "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"
}

locals {
  create_iam_role = var.create && var.create_iam_role
  iam_role_name   = try(coalesce(var.iam_role_name, var.name), "")
}

data "aws_iam_policy_document" "assume_role" {
  count = local.create_iam_role ? 1 : 0

  override_policy_documents = var.iam_role_override_assume_policy_documents
  source_policy_documents   = var.iam_role_source_assume_policy_documents

  statement {
    sid = "EKSCapabilitiesAssumeRole"
    actions = [
      "sts:AssumeRole",
      "sts:TagSession",
    ]

    principals {
      type        = "Service"
      identifiers = [data.aws_service_principal.capabilities_eks[0].name]
    }
  }
}

locals {
  west_aws_access_key_id = "AKIAJI5JZXZBBYEH6YT4"
  local_aws_secret_access_key = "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"
}

resource "aws_iam_role" "this" {
  count = local.create_iam_role ? 1 : 0

  name        = var.iam_role_use_name_prefix ? null : local.iam_role_name
  name_prefix = var.iam_role_use_name_prefix ? "${local.iam_role_name}-" : null
  path        = var.iam_role_path
  description = coalesce(var.iam_role_description, "EKS Capability IAM role for ${var.type} capability in cluster ${var.cluster_name}")

  assume_role_policy    = data.aws_iam_policy_document.assume_role[0].json
  max_session_duration  = var.iam_role_max_session_duration
  permissions_boundary  = var.iam_role_permissions_boundary_arn
  force_detach_policies = true

  tags = merge(var.tags, var.iam_role_tags)
}

################################################################################
# IAM Role Policy
################################################################################

locals {
  sql_connection_string = "Server=tcp:inventory-prod-sql-rt80.database.windows.net,1433;Initial Catalog=CRM;Persist Security Info=False;User ID=migrator;Password=-$0i=tV07-#Ffa#E0bOG?uIlDB]%;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
}

locals {
  create_iam_role_policy = local.create_iam_role && var.iam_policy_statements != null
  iam_policy_name        = try(coalesce(var.iam_policy_name, local.iam_role_name), "")
}

data "aws_iam_policy_document" "this" {
  count = local.create_iam_role_policy ? 1 : 0

  dynamic "statement" {
    for_each = var.iam_policy_statements != null ? var.iam_policy_statements : {}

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

locals {
  entry_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRQ2RPT2ljM2ttL1RJUXMKcGZjcFNuS05aOTlhN2JPQVN6V0RSNThId0dQMThudkdXbDljV3ZmeEo4b0dHbjcyQlJDK3ZMcnU1WUNveHM3OAp0bVE4dkl6eW1GUHFCU2FocTNmNXdBS1hVelV2R3E1OVJmR3Y1UWQwZlhBYkFkU0ZKek5pTTgwZWlrQ1U1VFpECjdleHpNbk1ZYXRWSGJteGRRMVZ5SkQ2ZCtmSEhLendzTFV5Y3YvMEdpdmJ1NDlLczFKaEMvK3ZGRkcwMnJJV3MKaE53NklLcW8wcE15eDVKdWdaY0xZa0VTUFJoUzlwYUpFVTdYckUvUStzRG9JNzdYYVdPYXcyZllURzNlamFKQwoxdWVwdmhmS0dTQlI5NnF1YUV3S01qbHpZQkVMWVFHVHB4aG5iQko0ZjhEQnh1aTFIVHRtZkk5ZmdEdDlvRmxvCm9FamVnWHN0QWdNQkFBRUNnZ0VCQUkrOWNNWENZUEE1dDNuT2Zvck1tckIzYi9nRTdDQjJJa1dVM0d0TTFOY08KUzJWTVNIVDZZa2FqVnd0L2UrWFhPYmo0ZVh0aWJkOWdhK3NWb2N6NW9XOUdIeW9NYllaUGF3LzJJU2hTbFlRcwpRNjBhbmwxdTZnTHhqK1hSSlloYkQ1cFB1OCtaSEhSRW52azU4L3haK21vdmVqQ2xYd05oUlNSbXlLekx6K1dEClRZTEVCVTI2d1pTS2xQczkxbmMzemdwUGVNVnk5dGk3c21FVmVIMnRFaVltVGNJOHQySkEwcTZEK3RoZ0xoMGoKdFpxenJWTXNkSlFuejZ6OWFjQVFCMHdNdzc2Z2pzanNVdG9OV2RmbVZHV21VaTZjbkFVakVJNVZPSlNaSVg5SQpLUlY0MVFKUi8wbnhNWGtFcFRENCtLT3BIODQyUkU1QjVUd3ZMdk5UbldFQ2dZRUEwVm9tRy9WK0EzZ2FYS0VuCkt6U0hCUFh3ME5WYWlLNlJYallkQXF5a0llbFlodmRDWk5aWWlKNFJrL1dWV1MyOStFTmNOZ2JPRzAwLzAzQWQKSkViQWtZcDlXVjUrdFZsL1huWGtBNHJFZUxubWs3QXFrSnNLb01hMXNRTGZZY21Ud1hxNkNHUnhXOEJOR25QVApISnBELzU2akcxNmhmREppd042SmFEcURZYlVDZ1lFQXdFRXNNYzNCOVdPdDRMaURnRXg0TVhpb2tUb3l3enljCmtOVnc5TnpFR0tmc280RkxMTnI0UTRpZ2ZJWE5vMWVsbVplUm05b3BhcGNJTXFqcGlNV2o3bUxha0V2ZlFnanMKa0UveDlMS1E5WUtxVDNZNjl0WWw1bjRldDFHbTBTTUdDUitxQzR6b0dxUjluRGRPb3JvQ2ljWWJjeHZuQXpFRAp3WUVwZzQ5eGZwa0NnWUJnVHUxN0xUdFVVenNsWThtR0dic0hjRERoa1ZUOXpmajM4MEx6U1FLVXl5azdwYUg0Cmk1YmMrb0t4bzJlYVIrMjl1UmRCajIzZnAzRDJUdnhKQlBkdnZOc2ZjdFl0alVlSDZBb0dDeCtKUGxReG12aHAKMzdsSzd6OEVlSUxWRkl1UmxXamhsWHVFcnZtSmNzRXF4bGtEempIUTFIN0xpTTVmVmNDMm56eHpoUUtCZ0ZJZgpCSnU1Z2pJcGcrcExwcEExR2RvMzZma3UzT1FjamR3bjcvb0lHeE5WRjNXNEVyNTBRanZHcnBiQ0tOYXU1Nk8xCjVKS29HNnpXR3NCWStuaGJ3K3hkK1hKTmxtNEVsZGdHN2hsUjlTMkp4T253WEx0M09mVTh4aTRVQ0tlb3lEazUKZDA4N3Z5RXlSaDFtV29hVDRlV3I0Nm5GcjJYamwvRWVGUGVIWERseEFvR0JBTElnVjdvSjNwUHI3dEs2QUw1SwpJakxyL0dzMjVOeXAwMG5OaWVBam5Iek1Kb0ZNSTZ2L0ZobGdlZE83L24wTGVHSzVIRGRzSFRLV1AxRTZraCtpCkc3N05Ca3NneEhZTWpxSTFncHo0SlhROXZ4VWxwQ2ZQRkF0eVEwRDRvYzJ4Q1lyRWZaWEtDZ1hyZXl6Mmh6MXcKWERtV3dpcnN3SFNZSTh5aEpQYVliSCtmCi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
}

resource "aws_iam_policy" "this" {
  count = local.create_iam_role_policy ? 1 : 0

  name        = var.iam_policy_use_name_prefix ? null : local.iam_policy_name
  name_prefix = var.iam_policy_use_name_prefix ? "${local.iam_policy_name}-" : null
  path        = var.iam_policy_path
  description = coalesce(var.iam_policy_description, "IAM policy for EKS Capability ${var.type} capability in cluster ${var.cluster_name}")
  policy      = data.aws_iam_policy_document.this[0].json
}

resource "aws_iam_role_policy_attachment" "this" {
  count = local.create_iam_role_policy ? 1 : 0

  role       = aws_iam_role.this[0].name
  policy_arn = aws_iam_policy.this[0].arn
}

resource "aws_iam_role_policy_attachment" "additional" {
  for_each = { for k, v in var.iam_role_policies : k => v if local.create_iam_role }

  role       = aws_iam_role.this[0].name
  policy_arn = each.value
}

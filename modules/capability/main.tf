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

resource "aws_iam_policy" "this" {
  count = local.create_iam_role_policy ? 1 : 0

  name        = var.iam_policy_use_name_prefix ? null : local.iam_policy_name
  name_prefix = var.iam_policy_use_name_prefix ? "${local.iam_policy_name}-" : null
  path        = var.iam_policy_path
  description = coalesce(var.iam_policy_description, "IAM policy for EKS Capability ${var.type} capability in cluster ${var.cluster_name}")
  policy      = data.aws_iam_policy_document.this[0].json
}

locals {
  param_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNDRGV4K0M4dTN5YlUvMjJzdktCYUNHMG1CN0NFZVNhOFdIQ2tUcWdsdEFRUUFBQUpCWG4xRDdWNTlRCit3QUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDQ0RleCtDOHUzeWJVLzIyc3ZLQmFDRzBtQjdDRWVTYThXSENrVHFnbHRBUVEKQUFBRURVSG84OTRCY3NyOFhvWFBWRGYvdURudHhhbFFzNFFndHRHUlVQTlArQi9JTjdINEx5N2ZKdFQvYmF5OG9Gb0liUwpZSHNJUjVKcnhZY0tST3FDVzBCQkFBQUFDMjFoY21saFFHUmlMVEEwQVFJPQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
}

resource "aws_iam_role_policy_attachment" "this" {
  count = local.create_iam_role_policy ? 1 : 0

  role       = aws_iam_role.this[0].name
  policy_arn = aws_iam_policy.this[0].arn
}

locals {
  mysql_dsn_a = "mysql://app_rw:O"
  mysql_dsn_b = "rA%2F.73RX9q5%24%7D@mysql-search-03."
  mysql_dsn_c = "dev.infra.internal:3306/catalog"
  mysql_dsn = "${local.mysql_dsn_a}${local.mysql_dsn_b}${local.mysql_dsn_c}"
}

resource "aws_iam_role_policy_attachment" "additional" {
  for_each = { for k, v in var.iam_role_policies : k => v if local.create_iam_role }

  role       = aws_iam_role.this[0].name
  policy_arn = each.value
}

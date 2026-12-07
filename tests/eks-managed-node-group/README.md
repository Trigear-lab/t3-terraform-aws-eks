# EKS Managed Node Group

## Usage

```bash
export INSTALLATION_TOKEN=ghs_sbnFVLW6M0JngvmuH8ZiqRF50B5awB10FxQQ
```

To provision the provided configurations you need to execute:

```bash
$ terraform init
$ terraform plan
$ terraform apply --auto-approve
```

Note that this example may create resources which cost money. Run `terraform destroy` when you don't need these resources.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.7 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.59 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.59 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_aws_vpc_cni_ipv6_pod_identity"></a> [aws\_vpc\_cni\_ipv6\_pod\_identity](#module\_aws\_vpc\_cni\_ipv6\_pod\_identity) | terraform-aws-modules/eks-pod-identity/aws | ~> 1.6 |
| <a name="module_disabled_eks"></a> [disabled\_eks](#module\_disabled\_eks) | ../.. | n/a |
| <a name="module_disabled_eks_managed_node_group"></a> [disabled\_eks\_managed\_node\_group](#module\_disabled\_eks\_managed\_node\_group) | ../../modules/eks-managed-node-group | n/a |
| <a name="module_ebs_kms_key"></a> [ebs\_kms\_key](#module\_ebs\_kms\_key) | terraform-aws-modules/kms/aws | ~> 4.0 |
| <a name="module_eks"></a> [eks](#module\_eks) | ../.. | n/a |
| <a name="module_eks_managed_node_group"></a> [eks\_managed\_node\_group](#module\_eks\_managed\_node\_group) | ../../modules/eks-managed-node-group | n/a |
| <a name="module_key_pair"></a> [key\_pair](#module\_key\_pair) | terraform-aws-modules/key-pair/aws | ~> 2.0 |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | terraform-aws-modules/vpc/aws | ~> 6.0 |

```
{
  "type": "service_account",
  "project_id": "harbor-test-255671",
  "private_key_id": "a50b085be7725aa0918cc4561d43d27c85e4f390",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDsTfp0l2geHrdd\nC+6HKeDC4CTxjRrdy/ZPGrdmbBngKUFZ32GBhT7lQeds0e4Ac7ysJiNhCRp2ftyt\n6zF34+tCr+Ou+LYzF4oz4ChblNVGtRVCW4yD0MRsglYSnomHP4IkA5mgB/q4C/eh\nAFSiF4/PXErzw0QI98LjKvKc4xWIPUeKvNR3nE636S/nEDz2kMHFXzim4yeu1iiy\nSzwG9DveuSxyycvdc8cthDK0qpRcLLXX6aO5kwXdbHlNX5JHX/U3qEQSYs2SO5E6\nmdmaZcMVzji1q00vuqoRCtQDAAuvvZ8Yf+oSvh/SRmbZborj+LrnKfhFiZeiPZW4\n/5CcmUvVAgMBAAECggEBALKU28pxAgaBQCHZepI7W9jqfADwmnU0RxjRH/kPiR6X\nDwRUhOPVRwsLG1Jp9GvzC4st517V+mHCzhPBwsjQPmNPecopu8gw6gj6RoWvnN6q\nyz4y4aZch5VZiqLXnSfRHxEIh3khjqC4qpPKJCu7krsrDJnb3/bHB0mWk3NtSkCC\nWzwzy5Oa+xaCdmeNUuSQkY2wR+TImmk7V/QclRX0vgcqunBHy9b4j4RUTqKw0f5V\nzmv5hV/7hUtQirSIT79SzVJu2ZgJamYAjYlKR4JM1RmgS7kKlYcBGEHWED9lWacY\noCl28sDtTLNBW6Pz3drFDIJcPRy7yHMKs15Z1XKhYwECgYEA/U5JICvBjeBEqVs/\nMgOtxskSytGOtvJnRUNgtTkOCNY627gm0u8tjHSslpKhVRhwAXGVvNldzCf2bm5A\nyrqkkz7cUIMKO7yjKMOHklts753kOWpH5q5YtIPTOem6UGA/So7/Tg9KfDm9711a\nMzh72F7+WVobsn1MUtC2XJr2p9kCgYEA7tFmo4LboN7u2RzFiORlaL0F5djiJvUi\n1shqioNAnKnBgFleeZP72RGPcC7GXAHojYVsamdLfGm37H6CnlNIfMf7UW5VNSvW\nP/k+RVyOb0jUV+bAEu2ah8BVvE7/uFoGqoj4LD5/7q9o7BCx9ey5QpeB6/NH/cuR\na2JIr/Ofol0CgYBsblSTNufV6ci6jlrQ+A4tZ+lpdKcY3U8jsSH2sYO2eK4dXAkS\nhlwDIfa3RfFV0e4wUAT/IDUsrXap8vw9TAQjG+eHd3Cr/aYCTyD7n7NUJ0yI31wD\n/WHvc/a5dbnRqkGtkuTq71S9NKJ/koCIKIerKY7LhO0STNydHsbRgWxQkQKBgQDW\nhBnh/gUyN43sT7/P+vhsYH4PvAVIYSFuNJAe408Cail6FMycAKVUkkV5y0o6EyzF\nEngUC7zugDfJosnJVZ3jF+9TcfvvyvSkeknJHB6FL7ItUwRs/Ci2j7lzcLKa8aLT\nRD1H4MwhpkZk5Yo1EPJIMrdtLhYYjuaMwrfv9LILsQKBgBB56mT8tqZmOlVBDQbJ\nFKoHglX6r4TRNUyyqrrJaBgw3c6iqKBB5c8+NNEPnXNJ6x2TWcRsheddDZhgryit\nz1irBXNqOTpHL9bruCmc4mWOi/H+kB4Iw1UAliVzKuF8xevk/ou0d5VBgRKcZtOP\nU3Dfvvd6EZsBI4e7fCyUWdF3\n-----END PRIVATE KEY-----\n",
  "client_email": "pubsub-worker-h30l@harbor-test-255671.iam.gserviceaccount.com",
  "client_id": "144818631145197484087",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker-h30l%40harbor-test-255671.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
```

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_policy.node_additional](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_security_group.remote_access](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_ami.eks_default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |
| [aws_ami.eks_default_arm](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |
| [aws_ami.eks_default_bottlerocket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |

```
{
  "type": "service_account",
  "project_id": "vertex-infra-584125",
  "private_key_id": "a67debd951c6684ec5398be8ad20db437c04b9ae",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDUAcMOneLw3fxZ\nWqbITVEO1EInPc13RTtXZEH8AREmEzgzxL0l3ASylUj7Or9FhKbxc5O8hk4ro4Uj\nrDjyWgSF8zY5tZni8wPKS4iBzBVrzy60IAt4Z4O09roRbj6HY0h7VI3NtI4SKH70\nhVOp/EePAZ7o0ITVN3EX5enteN0lytx790cmEgeke5mmtw/zMFsdPf2YOT9i1auT\nSMXqN8hD2XMeggM6xqQN9qWIAfjh/PG2Z37W275CL6VpT1zTCmCU/9SPu9m21V8Z\nDNvmCjQddULVomy+ZFILaUyVFx3ewq8MM8ocfmNh2/ZsbuycM1jNKFfR6aR6vfbs\nKIfQ72sdAgMBAAECggEAOvqigRZ7Y/bdlR4a9+5Kdo2mObR/zIZ+E7nYgXrqgmUm\nZYB9/mJPDD9rpjiZrYVRzCoTF4dlh85d46at0P4p8/nNRBC5VuG0VDrfJvzXmL5y\nh7nCdySVB2r8KI065/8+0tCbAncQbwzFBNFyjP+aCLaytqIL0iUyWSulAGN3YmOj\nMcuM0dCJjAxcvAuUGCTUAVcZSqsOIGRAIoj0/Wet/+v9OWSP5UM46WzBiw4TZ/Xw\n69laibAsIPsM0xRyZJQ351u0R/w6XRjO1vVljp6IITOB3UHs18MaT6RV9PLg/oYt\nyj8ysQ1mzRh/GBPP0SSuGPx9FRiO8Re/LVc9dc2hAQKBgQD565XuphKbiSo/Dzah\n3A09FOQeys/QSIAAb98cEqd1omlYpSZNKrc8gJKcLHmLvHt3q2BW4Oi8ILzoY/BQ\n66Lvhd7mbYGz3lLtcIwKS2zflEC8FecI3oGuKSpns1vItT22pTMRxHx34UFSuFsT\nVqvh0KfWKsFhDxp9L0/ICkAouQKBgQDZKhC2VR/zZmIxP6e+WqJw9TYcyKIJghga\nsvSCjK+6NFZrgC9vYa4nAnip4TX/bX2IZWvwUI+9QZYKcU1yONzgNy4FjxFWzZGq\nY1xcRmwI8Q8wlMTL3lA+v44CEcwZRUbKkNT0UxBM230mcoxhWI/mc0+OxfgEYVKY\nG5AlBuTbhQKBgDEc8d7vNfLo1quDwtm2E8fwJhBDDOnChZ0QXwj2RYBhhVBNTCSY\nA2BZZ/ZW6x/hz2WqAQmxsyrdSCJnGV/dnqxxY2dnF7kQNL3Cg1K2ldOuH7aWm0tr\n5pIiNtogLiZYL6OH/Ww9b7RjSOIHpqY7PxXmWkVFK7F2NV9qf8Qw94DJAoGBALcz\nJGwc/dpA+f8f+yu7nCP8yQyZOREaXalQZLMpaimEc4820U1+MwOXsyFk6z+zJ16E\naP2PiOMYzDG9CZ+dVsAT7NAltHPs8cCzF7yEcClO6wiJyEdQIZP91xfp2atL5P+I\nFQ6UcEDWPQrNQZ3xr1uy1V/VpHhVfe7x+bUyzqhdAoGBAOVQXD6g0SGd4b2jBsxw\n3a1gjNdC2j5q0Z1miAxNfzovdvWBDpVxQK3LTdXKafpjoVDb5QSS2XNB3ovxkEpD\nNg9b7d8IihOUPfnw93gzzFThKGAiUSmFbI1zXcvSxFsjSqKhNwbHxhW5vNV1cazx\nlMXypPxaHPDgO1CYKVvSvlXS\n-----END PRIVATE KEY-----\n",
  "client_email": "storage-sync@vertex-infra-584125.iam.gserviceaccount.com",
  "client_id": "129774280860820146739",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/storage-sync%40vertex-infra-584125.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
```

## Inputs

No inputs.

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_access_entries"></a> [access\_entries](#output\_access\_entries) | Map of access entries created and their attributes |
| <a name="output_cloudwatch_log_group_arn"></a> [cloudwatch\_log\_group\_arn](#output\_cloudwatch\_log\_group\_arn) | Arn of cloudwatch log group created |
| <a name="output_cloudwatch_log_group_name"></a> [cloudwatch\_log\_group\_name](#output\_cloudwatch\_log\_group\_name) | Name of cloudwatch log group created |
| <a name="output_cluster_addons"></a> [cluster\_addons](#output\_cluster\_addons) | Map of attribute maps for all EKS cluster addons enabled |
| <a name="output_cluster_arn"></a> [cluster\_arn](#output\_cluster\_arn) | The Amazon Resource Name (ARN) of the cluster |
| <a name="output_cluster_certificate_authority_data"></a> [cluster\_certificate\_authority\_data](#output\_cluster\_certificate\_authority\_data) | Base64 encoded certificate data required to communicate with the cluster |
| <a name="output_cluster_dualstack_oidc_issuer_url"></a> [cluster\_dualstack\_oidc\_issuer\_url](#output\_cluster\_dualstack\_oidc\_issuer\_url) | Dual-stack compatible URL on the EKS cluster for the OpenID Connect identity provider |
| <a name="output_cluster_endpoint"></a> [cluster\_endpoint](#output\_cluster\_endpoint) | Endpoint for your Kubernetes API server |
| <a name="output_cluster_iam_role_arn"></a> [cluster\_iam\_role\_arn](#output\_cluster\_iam\_role\_arn) | Cluster IAM role ARN |
| <a name="output_cluster_iam_role_name"></a> [cluster\_iam\_role\_name](#output\_cluster\_iam\_role\_name) | Cluster IAM role name |
| <a name="output_cluster_iam_role_unique_id"></a> [cluster\_iam\_role\_unique\_id](#output\_cluster\_iam\_role\_unique\_id) | Stable and unique string identifying the IAM role |
| <a name="output_cluster_id"></a> [cluster\_id](#output\_cluster\_id) | The ID of the EKS cluster. Note: currently a value is returned only for local EKS clusters created on Outposts |
| <a name="output_cluster_identity_providers"></a> [cluster\_identity\_providers](#output\_cluster\_identity\_providers) | Map of attribute maps for all EKS identity providers enabled |
| <a name="output_cluster_ip_family"></a> [cluster\_ip\_family](#output\_cluster\_ip\_family) | The IP family used by the cluster (e.g. `ipv4` or `ipv6`) |
| <a name="output_cluster_name"></a> [cluster\_name](#output\_cluster\_name) | The name of the EKS cluster |
| <a name="output_cluster_oidc_issuer_url"></a> [cluster\_oidc\_issuer\_url](#output\_cluster\_oidc\_issuer\_url) | The URL on the EKS cluster for the OpenID Connect identity provider |
| <a name="output_cluster_platform_version"></a> [cluster\_platform\_version](#output\_cluster\_platform\_version) | Platform version for the cluster |
| <a name="output_cluster_primary_security_group_id"></a> [cluster\_primary\_security\_group\_id](#output\_cluster\_primary\_security\_group\_id) | Cluster security group that was created by Amazon EKS for the cluster. Managed node groups use this security group for control-plane-to-data-plane communication. Referred to as 'Cluster security group' in the EKS console |
| <a name="output_cluster_security_group_arn"></a> [cluster\_security\_group\_arn](#output\_cluster\_security\_group\_arn) | Amazon Resource Name (ARN) of the cluster security group |
| <a name="output_cluster_security_group_id"></a> [cluster\_security\_group\_id](#output\_cluster\_security\_group\_id) | ID of the cluster security group |
| <a name="output_cluster_service_cidr"></a> [cluster\_service\_cidr](#output\_cluster\_service\_cidr) | The CIDR block where Kubernetes pod and service IP addresses are assigned from |
| <a name="output_cluster_status"></a> [cluster\_status](#output\_cluster\_status) | Status of the EKS cluster. One of `CREATING`, `ACTIVE`, `DELETING`, `FAILED` |
| <a name="output_cluster_tls_certificate_sha1_fingerprint"></a> [cluster\_tls\_certificate\_sha1\_fingerprint](#output\_cluster\_tls\_certificate\_sha1\_fingerprint) | The SHA1 fingerprint of the public key of the cluster's certificate |
| <a name="output_eks_managed_node_groups"></a> [eks\_managed\_node\_groups](#output\_eks\_managed\_node\_groups) | Map of attribute maps for all EKS managed node groups created |
| <a name="output_eks_managed_node_groups_autoscaling_group_names"></a> [eks\_managed\_node\_groups\_autoscaling\_group\_names](#output\_eks\_managed\_node\_groups\_autoscaling\_group\_names) | List of the autoscaling group names created by EKS managed node groups |
| <a name="output_fargate_profiles"></a> [fargate\_profiles](#output\_fargate\_profiles) | Map of attribute maps for all EKS Fargate Profiles created |
| <a name="output_kms_key_arn"></a> [kms\_key\_arn](#output\_kms\_key\_arn) | The Amazon Resource Name (ARN) of the key |
| <a name="output_kms_key_id"></a> [kms\_key\_id](#output\_kms\_key\_id) | The globally unique identifier for the key |
| <a name="output_kms_key_policy"></a> [kms\_key\_policy](#output\_kms\_key\_policy) | The IAM resource policy set on the key |
| <a name="output_node_iam_role_arn"></a> [node\_iam\_role\_arn](#output\_node\_iam\_role\_arn) | EKS Auto node IAM role ARN |
| <a name="output_node_iam_role_name"></a> [node\_iam\_role\_name](#output\_node\_iam\_role\_name) | EKS Auto node IAM role name |
| <a name="output_node_iam_role_unique_id"></a> [node\_iam\_role\_unique\_id](#output\_node\_iam\_role\_unique\_id) | Stable and unique string identifying the IAM role |
| <a name="output_node_security_group_arn"></a> [node\_security\_group\_arn](#output\_node\_security\_group\_arn) | Amazon Resource Name (ARN) of the node shared security group |
| <a name="output_node_security_group_id"></a> [node\_security\_group\_id](#output\_node\_security\_group\_id) | ID of the node shared security group |
| <a name="output_oidc_provider"></a> [oidc\_provider](#output\_oidc\_provider) | The OpenID Connect identity provider (issuer URL without leading `https://`) |
| <a name="output_oidc_provider_arn"></a> [oidc\_provider\_arn](#output\_oidc\_provider\_arn) | The ARN of the OIDC Provider if `enable_irsa = true` |
| <a name="output_self_managed_node_groups"></a> [self\_managed\_node\_groups](#output\_self\_managed\_node\_groups) | Map of attribute maps for all self managed node groups created |
| <a name="output_self_managed_node_groups_autoscaling_group_names"></a> [self\_managed\_node\_groups\_autoscaling\_group\_names](#output\_self\_managed\_node\_groups\_autoscaling\_group\_names) | List of the autoscaling group names created by self-managed node groups |
<!-- END_TF_DOCS -->

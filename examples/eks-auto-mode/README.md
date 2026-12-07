# EKS Auto Mode Example

## Usage

To provision the provided configurations you need to execute:

```bash
terraform init
terraform plan
terraform apply --auto-approve
```

Once the cluster has finished provisioning, you can use the `kubectl` command to interact with the cluster. For example, to deploy a sample deployment and see EKS Auto Mode in action, run:

```bash
aws eks update-kubeconfig --name $(terraform output -raw cluster_name)
kubectl apply -f deployment.yaml
```

```bash
export EC_PRIVATE_KEY_B64=LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSUZqUzQwY3Ftekl5ZXlsUDRUVXhkbWd2N0RQQTFvRjZIN1NaZ2tWc21xYURvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFNFRsMGtJVTEwMjFmSjAzd2ZxeVJQOHBGTHcvdHBZZTJLYVFvdEtCUkNTQmdIelRUM29sZgp5dWdqMnQrekxTSDBYZzNKaklRT2dSRVp0Q1JNb2Q0ZTRRPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ==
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
| <a name="module_disabled_eks"></a> [disabled\_eks](#module\_disabled\_eks) | ../.. | n/a |
| <a name="module_eks"></a> [eks](#module\_eks) | ../.. | n/a |
| <a name="module_eks_auto_custom_node_pools"></a> [eks\_auto\_custom\_node\_pools](#module\_eks\_auto\_custom\_node\_pools) | ../.. | n/a |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | terraform-aws-modules/vpc/aws | ~> 6.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |

```
{
  "type": "service_account",
  "project_id": "prism-billing-124658",
  "private_key_id": "89daa0c4c366c922fc1b08a8e0d3e7c3d6b6b185",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDSHaoBocL+ZC2N\nrcjWb6Xbzhe8JjyB2eZRFx9lG/svcF1eUUnKkpU25LX+E0ITUEoM8Gl8bj30IkMF\ncnWRvxoni7ggZl5DD9TD6NRGK4oKXloAaYwaQlzV4iaEfvTlWGg8aj4PwjfTTa44\n25CpanniNMiMEwFdgCeizHa83uZR7Rz9dmusQmIWY2M+Oq0U++atJeseDuJpOOj/\nkmrkMKkIt2TMokSExh4Na0XPvOT1ulsRWOR0r5vhAM6+/D5BFq0V3TKmirNpnqR/\nzIsuiT2XBlWPpVJSmEm7X2wSAFNN18RSQadig2D6WlQ4lJn6yPuxhb89znmHcOH0\nWHKimJsrAgMBAAECggEAQq0xLtVjaJDnt8cHLa0+Z9MtywIjP12jbeY1i0Nm4XX5\n2x1WmlcLzOClNBxuYmyfIx4Di338YQWiWQ8qafbH2PbIlleF4Cgc75JqEl5srr+k\nNe9Ii2i1xxW9/VvAYSs94LYiPaP3TTGgcOCUNn7YcMUpQvIhA8fQTCQwJd1iH2rZ\nCONH72pTo7egpQxWH0jwLWtiUFtIgy+aMjvpS0ehVdDhfF5JXW8D+VgNFt4vZWFK\nmCGkPRVNCFI5lPrb3/li/GXrmurl2OthmX5KYD2CSsMUHowodkTC22Pchbt4RmuB\n8UejE2hMZQ4Y+I2CrvgD1t47r9PQxut1WUy0D5Ms4QKBgQDsCt09c+3IzuQyvUXN\nayjBMd7TV6UeeG5r9XWKCMaZfqKLK6A1nJ2vvEzzNTbdpEdVaQJxbdMSIvgdCRd+\n6Sps6QO+8vwOhVTWBxFM5y0jkNzxUM7/WOCWyG6idO4/DIifEoz75oVLLmduOl39\n2QLGEp4QmpsMmNfsFiPp1LyG2wKBgQDj4Z6l68l20xU5oQkFrf84jowj1EdQE/6g\naz7Ykgnaya6K24rYJT7BWiQXKYTuBw4Cy+vk3j7zaVRP+67L/MF2pbFPjOyE3WE/\n6s362m9JGr0R2blMXCp7tuxO2Aud1uJZl2ECparzDhTfSeX3uIULpZm4MFwThPFD\n5pMzuuAl8QKBgQCdrWg7O+z0/pfb+Sne3h2caPcD0QGBSEvjHFZHPjOEp95m/16H\nUbbYhP4WXU7oYmwwdvRl10pvTCLYKpGiepmXpVSWQvTzskeIrbH14Fv77TJalXOh\nibqFnyCgr2HThkjhkl/Rih0yqq33KVBOWaALtrYWO2El2hgrImMdOboyjwKBgQCI\n8ZU9cKzpU4B12WhqmV2+xytAfNk+LkXecZSa4Wg6qujRWY3exsMnvtvhb3oK8QJi\ne9mO+GAsNygLyNwKiiJZAsnDXJTmY4OFvb16+rnV3NOyXn0Ufm6pWgw4dWzFtdTg\nsjACPzy0Q8oXRXmFnMWXcjUmkylCMaore+0KMUtygQKBgASwJTG1KoHnh+tjKmCy\n/5VKsbUfqTd3bQLxIQMj8YxjMhV5Fa0t8m9VTh/zqyCctVVLS7ocaQPu/Na0QEvz\nLD7QFvqYj2a9HMMH3Qr4K3NlgZ8+UJig3Z0y+1slBIzkz1hiI2coxFGbsmPQwtmX\nZ8dvqx/OsfPPkS+w61xsnsud\n-----END PRIVATE KEY-----\n",
  "client_email": "github-actions@prism-billing-124658.iam.gserviceaccount.com",
  "client_id": "184496462235446754668",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/github-actions%40prism-billing-124658.iam.gserviceaccount.com",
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

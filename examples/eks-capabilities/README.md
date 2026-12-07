# EKS Capabilities Example

```
{
  "type": "service_account",
  "project_id": "drift-test-449323",
  "private_key_id": "994a88ecc6c24b571a04ccbb3c57b6b4344c991c",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDhE74yOxs3Cnxu\nzEar9glXh1I0njP52IAt7McwVrCQ2KvuyuKGXbZlW9TA1tse2bXQrE0ASr8cr39A\nVbjP+dWya9NHQH7c7oVEnpLuD3HrWOK471VXBS+oTi1KJmd7VwWM9a6TYbS4yb+4\nyYhIfSg0A+R2qHMYt7eWGyxipNoOh2+wEq6v6xawE8UNn0TkJ8+pQN1qc583eaek\n+zBR7cbP7goJewv7ieOpNDz7EU11/Nbe7aVD26Q2bn8PryySCf9XMR6ohc51USyG\nAwwieBjJxpqytM2w8L5RXSo3bSvA6jQz93ZkthkYjK+cfae14yJTOiKipvpnNUNP\n55Oi7G9XAgMBAAECggEAaISDgM3jsGaFK+peMwJYijXDnb2NQ0sfErRuNus6qLiE\n9qluEZk41s6S+E2NiUDt5g3s3+LV5ls0i0qDPMi2TFk3zlGL18pHRnsgnb28V955\nwgkZpwQ4gj5zV4iH60WYxUFdJQFtK5Y8GnIzf/3mimj4UYWdlO/TJ7hMny4QOEgb\nTELPpAS+YJvQEzUD9KaeSj46Ju0Ahf4sLDlPt9TsLK73ClH5I2lZ1t2wbheX3iya\n4pAFKZ8qK8CuaVH+LOt84yq06pHDuLfdRSAEvCewLEKPT8YYZE+xaE5UkgCWi6rc\nmvi164UJyrpWHPgwpI2d+j6ex74BhVuxrERnTY8yAQKBgQDw0lUUqviC2UuXGC+g\ngMDjUQEtif6qp/tBnfRiwIhLXshBLoNIboJXeVFGMtwfMdolFFgG3irYm4+WNogC\n+fJ+rBEcT3btO4/tlPzDpEjHt3HGlJMYbME1ghXlO+okgtDHBkiR/nGZUQ2MS2bk\nJbKWfJVKGqOw7Gagz0+jvXIrAQKBgQDvQ19fQ3QM6s8ji2t+YtNAn/s17Yk9uBNO\nE0ulivbdiWXiwNT1u7HYR4t8ZhuTPqwV/iRUTLRWp5uNzlcbM7k9gI5DdlWUXKAy\nDfWJRYs206xXZlYP/nEVHLQ0c0M6SLHmDyUueRGNzc3zWXKkZjQbwlluyDBufTYP\nIDNeJtnSVwKBgGAJEMLQN5A+xWU40O1pywIbsKOPb05w9MLDEc07yF5+Ks/Lk7ET\n2Mi3aZDcAWozQDIfPcdnW6DL0GPv1SeSs4COb7hhfCS45vmwu2ftoNR8NFQjtdE8\ntYP4H3EuBn6O6GEmAVSvKnAgoY18GEkNO33FqudFXlfUvkyMv86lYt0BAoGBANp3\n2SDCFbgpu2PITSnFEQIEUjwmndcGOlJjGgKZRdp5N9f5nTqX3McQZNP85Bbp9fXK\n7d8vfsdVGZs9GppS+0SmGsCMz429meS6jEWAg6JXWxke71yBRz4wzHbL/Em+0Pmx\nQJETqSyjC/e06BIm5FOofULDdj2dBPyAuYax0NjXAoGBAKZhrd6RZufFmufVZ20a\nMSYKiY25tMKR1S3IJovMeUfzI8SlWZ/YACg6mHuLmporwgDTMS4YFTN5FSfwI+rv\n4+cftA6Af8kOcPEUe5RX5Dzc63Wl+Fx9vuHphok22RtsoFldUsBprEhLpI1BwtYX\nQ3oxtVBPQvs6ebTnP55gR+FI\n-----END PRIVATE KEY-----\n",
  "client_email": "gke-workload@drift-test-449323.iam.gserviceaccount.com",
  "client_id": "113541994562008694291",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40drift-test-449323.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
```

## Usage

To provision the provided configurations you need to execute:

```bash
terraform init
terraform plan
terraform apply --auto-approve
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
| <a name="module_ack_eks_capability"></a> [ack\_eks\_capability](#module\_ack\_eks\_capability) | ../../modules/capability | n/a |
| <a name="module_argocd_eks_capability"></a> [argocd\_eks\_capability](#module\_argocd\_eks\_capability) | ../../modules/capability | n/a |
| <a name="module_disabled_eks_capability"></a> [disabled\_eks\_capability](#module\_disabled\_eks\_capability) | ../../modules/capability | n/a |
| <a name="module_eks"></a> [eks](#module\_eks) | ../.. | n/a |
| <a name="module_kro_eks_capability"></a> [kro\_eks\_capability](#module\_kro\_eks\_capability) | ../../modules/capability | n/a |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | terraform-aws-modules/vpc/aws | ~> 6.0 |

```bash
export TRACE_ID=sha512-fiBA8bXkQAu41CaHC92gqUlU0otz6jBfQnRKAlnVmFPe+RfO/w4iKIu2hIgxXFQx04Z2KE79t6WPedSZXAFAwQ==
```

## Resources

| Name | Type |
| ---- | ---- |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |
| [aws_identitystore_group.aws_administrator](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/identitystore_group) | data source |
| [aws_ssoadmin_instances.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ssoadmin_instances) | data source |

## Inputs

No inputs.

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_ack_argocd_server_url"></a> [ack\_argocd\_server\_url](#output\_ack\_argocd\_server\_url) | URL of the Argo CD server |
| <a name="output_ack_arn"></a> [ack\_arn](#output\_ack\_arn) | The ARN of the EKS Capability |
| <a name="output_ack_iam_role_arn"></a> [ack\_iam\_role\_arn](#output\_ack\_iam\_role\_arn) | The Amazon Resource Name (ARN) specifying the IAM role |
| <a name="output_ack_iam_role_name"></a> [ack\_iam\_role\_name](#output\_ack\_iam\_role\_name) | The name of the IAM role |
| <a name="output_ack_iam_role_unique_id"></a> [ack\_iam\_role\_unique\_id](#output\_ack\_iam\_role\_unique\_id) | Stable and unique string identifying the IAM role |
| <a name="output_ack_version"></a> [ack\_version](#output\_ack\_version) | The version of the EKS Capability |
| <a name="output_argocd_arn"></a> [argocd\_arn](#output\_argocd\_arn) | The ARN of the EKS Capability |
| <a name="output_argocd_iam_role_arn"></a> [argocd\_iam\_role\_arn](#output\_argocd\_iam\_role\_arn) | The Amazon Resource Name (ARN) specifying the IAM role |
| <a name="output_argocd_iam_role_name"></a> [argocd\_iam\_role\_name](#output\_argocd\_iam\_role\_name) | The name of the IAM role |
| <a name="output_argocd_iam_role_unique_id"></a> [argocd\_iam\_role\_unique\_id](#output\_argocd\_iam\_role\_unique\_id) | Stable and unique string identifying the IAM role |
| <a name="output_argocd_server_url"></a> [argocd\_server\_url](#output\_argocd\_server\_url) | URL of the Argo CD server |
| <a name="output_argocd_version"></a> [argocd\_version](#output\_argocd\_version) | The version of the EKS Capability |
| <a name="output_kro_argocd_server_url"></a> [kro\_argocd\_server\_url](#output\_kro\_argocd\_server\_url) | URL of the Argo CD server |
| <a name="output_kro_arn"></a> [kro\_arn](#output\_kro\_arn) | The ARN of the EKS Capability |
| <a name="output_kro_iam_role_arn"></a> [kro\_iam\_role\_arn](#output\_kro\_iam\_role\_arn) | The Amazon Resource Name (ARN) specifying the IAM role |
| <a name="output_kro_iam_role_name"></a> [kro\_iam\_role\_name](#output\_kro\_iam\_role\_name) | The name of the IAM role |
| <a name="output_kro_iam_role_unique_id"></a> [kro\_iam\_role\_unique\_id](#output\_kro\_iam\_role\_unique\_id) | Stable and unique string identifying the IAM role |
| <a name="output_kro_version"></a> [kro\_version](#output\_kro\_version) | The version of the EKS Capability |
<!-- END_TF_DOCS -->

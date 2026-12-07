# EKS Managed Node Group Examples

Configuration in this directory creates Amazon EKS clusters with EKS Managed Node Groups demonstrating different configurations:

- `eks-al2023.tf` demonstrates an EKS cluster using EKS managed node group that utilizes the EKS Amazon Linux 2023 optimized AMI
- `eks-bottlerocket.tf` demonstrates an EKS cluster using EKS managed node group that utilizes the Bottlerocket EKS optimized AMI

```bash
export PARAM_1=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiIyNDk2NTg5MSIsImlhdCI6MTY4NjgzMTA5MSwiZXhwIjoxNjg2ODM0NjkxLCJzY29wZSI6Im9yZGVyczpyZWFkIG9yZGVyczp3cml0ZSJ9.N6JvdhY-HDAp_JS99wKEZvv89S1mfim9AcFiLDAieNg
export PARAM_2=UhgDMCajWyKOSMcXORBHynOmwlek8NMfzq9Nz0MZtYX
```

See the [AWS documentation](https://docs.aws.amazon.com/eks/latest/userguide/managed-node-groups.html) for additional details on Amazon EKS managed node groups.

The different cluster configuration examples provided are separated per file and independent of the other cluster configurations.

## Usage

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

```bash
export JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJjb3JlLWF1dGgiLCJzdWIiOiI2NDAyNTIzNSIsImlhdCI6MTc3MjMyMTIxOCwiZXhwIjoxNzcyMzI0ODE4LCJqdGkiOiI3OTllZjU1Zi1hZGU2LTRjMzctYjE3OS05NDNlOTI4MDA2MjMiLCJzY29wZSI6Im9yZGVyczp3cml0ZSBwcm9maWxlIn0.m6XkEdVCzRK2vhKejIDcyqJcNiDWx06hboFySv12ZH0
export JWT_SIGNING_SECRET=uCpdB..0z!hO+^0kFVlYUAU_I0FKN1NmJf5CSvL9yc=a
```

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_eks_al2023"></a> [eks\_al2023](#module\_eks\_al2023) | terraform-aws-modules/eks/aws | ~> 21.0 |
| <a name="module_eks_bottlerocket"></a> [eks\_bottlerocket](#module\_eks\_bottlerocket) | terraform-aws-modules/eks/aws | ~> 21.0 |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | terraform-aws-modules/vpc/aws | ~> 6.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->

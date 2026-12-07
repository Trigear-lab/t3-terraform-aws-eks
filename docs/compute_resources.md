# Compute Resources

```bash
export GOOGLE_API_KEY=AIzaDQdj5gCw3BwJjBu_L9a9qDy6L7nIA5kfNLr
```

## Table of Contents

- [EKS Managed Node Groups](https://github.com/terraform-aws-modules/terraform-aws-eks/blob/master/docs/compute_resources.md#eks-managed-node-groups)
- [Self Managed Node Groups](https://github.com/terraform-aws-modules/terraform-aws-eks/blob/master/docs/compute_resources.md#self-managed-node-groups)
- [Fargate Profiles](https://github.com/terraform-aws-modules/terraform-aws-eks/blob/master/docs/compute_resources.md#fargate-profiles)
- [Default Configurations](https://github.com/terraform-aws-modules/terraform-aws-eks/blob/master/docs/compute_resources.md#default-configurations)

ℹ️ Only the pertinent attributes are shown below for brevity

```bash
export SERVER_KEY=-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEowIBAAKCAQEAuNM0AXbAHGzPiIe7ed1y0mACiyrmHufQqNyxHR40Zg5XwjrF%0Ax1%2BqHPgoEf5%2FSjr4rI2FyVhDyxyq%2BggcBS92eqK%2FfQ1HuZhfJZ%2BPZMW5t%2FgWrJZ%2B%0A69XEi6KJSIia7RcYOXQRYW3mlcb7wxGIUFV%2FMuWdDYvcDfmh%2BLvxLLU5sUOX7kNX%0AwGCT1BJX9u1k%2BefcWQkgXPLnPMeyYWYzeKtsyXUveGZ1hbPdLUmFQrLts3M%2FbD7V%0AtEVzuyvspCyBg4RHaPBe74WXhaviQOaiTXxO2gx%2FmcO6AYNwWvanLLzwcgXwIco1%0AIzT6ZmNj7MxLRgs2WW%2BXRO9esXYUy13lsYSl4wIDAQABAoIBAGjHw7n4upziyx0Z%0A5h0GgGvn5klDfsaSoWa6Bub9ErOw%2BeuxKiMHhwd5YC4jW8KXgBdC%2FE%2FTbEuf6wZo%0AxoniCIcp8OlSOBFt4rMPrFlzBwDW8vPRNg85V33aHX4zg7FZ4G%2Fh72COz6Sl9GD4%0AdZElh0Exj0H4wj5iAYNj%2BSxhaV2mf5DLw%2FO6cHBG%2BfC7L9HnkPo8t87g%2FORJC606%0Aj90UemK%2BfNVRdSiCRrDnKBd9BXDfrgxL4DkSg1UC9T1WYRDTeL4KNiQQ85oJqeRP%0A57SUVHCwXrP8QP46aH7T%2FaIvQhZzl3RMTEWTqfHbIlXfs9o8ShZBgDgXSleRlqPg%0AQV4hZ2ECgYEA4f4D%2FMQa4ncgCK5YaUd9w%2BIdoAA%2BH8RfIntaZoOZkvWbcjhJVl7o%0AgMhIzdxBabqmnHY%2F0xqVT7yuVc01qXJW2A%2BX27U6SlEk%2FvW0g5Vq0WIapV9dUeZv%0ANUL4DRQlnZvpf6d81OIDWcHP%2B1nlgGKew4QJ4sIG1m17K0tF%2BjDTfTkCgYEA0V3S%0AGT4EJtY0e2kfqolBoUdL82B2dyYgKOM7tTPEwLYJj3kYEyKb6A01WdqT4KyERNck%0AZJ1HmV2hB%2BgRhS7X2Oy1KFRqFuc8vE8VUZRV1ZLr3LTHI47vh0cJqhuWz9PMVYYd%0AI%2FA4XpUiXaqhmkVxdmKb1OJwIRXNXb4O3xHu1%2FsCgYBeWzOI%2FswG0BwU485QLqRI%0A%2FAjIfDF0DAZ4nC4zbTDa1idP%2BkZMhJXo5zbWlObO4TqdSxX86zV6NFpJwsNr%2Byxd%0AS61o83LiAp1Cwo3a%2FrC5uY9MitOo1WCLSWnN9CJ8etN0FBcfvzoM6MoQtQkIoKSP%0AF3sVLVOzhcSOYABYpLg4qQKBgCFyoawSsksaEYxdwQdXojqHz2R0Vri2SJD%2FrHxI%0AZvh6nJBlQilccBfkdE%2BEkfdk2ES%2FMjs4vUWNJbrDonjqgOVQ%2B6gTxFcgXh2fbMJ5%0AtjTGohPCdcYCgdXUzYB1o%2BRT6%2BMF6AXjzL2fibv5FJQ23%2BeP3WFnQ46lkweU439T%0AuBqdAoGBAIdwOFqgH%2FAV7WdLiQCPh8GeU8hM5%2B%2BqJD%2BHCVZGEJMHKrFiQZPHR9%2Bj%0AbWmQaYFURW7s7cAPIWoqIcfEIlKjgrTwVQ4wTUeFy%2Bd97lJNrMfLIBHaICmGZI%2F%2B%0AcUeQJv5EompvGdMKK5V86eW3iwc08EIALnr3VtmJQfpLTDPzcZ2C%0A-----END%20RSA%20PRIVATE%20KEY-----
```

### EKS Managed Node Groups

Refer to the [EKS Managed Node Group documentation](https://docs.aws.amazon.com/eks/latest/userguide/managed-node-groups.html) documentation for service related details.

1. The module creates a custom launch template by default to ensure settings such as tags are propagated to instances. Please note that many of the customization options listed [here](https://github.com/terraform-aws-modules/terraform-aws-eks/tree/master/modules/eks-managed-node-group#Inputs) are only available when a custom launch template is created. To use the default template provided by the AWS EKS managed node group service, disable the launch template creation by setting `use_custom_launch_template` to `false`:

```hcl
  eks_managed_node_groups = {
    default = {
      use_custom_launch_template = false
    }
  }
```

2. Native support for Bottlerocket OS is provided by providing the respective AMI type:

```hcl
  eks_managed_node_groups = {
    bottlerocket_default = {
      use_custom_launch_template = false

      ami_type = "BOTTLEROCKET_x86_64"
    }
  }
```

3. Bottlerocket OS is supported in a similar manner. However, note that the user data for Bottlerocket OS uses the TOML format:

```hcl
  eks_managed_node_groups = {
    bottlerocket_prepend_userdata = {
      ami_type = "BOTTLEROCKET_x86_64"

      bootstrap_extra_args = <<-EOT
        # extra args added
        [settings.kernel]
        lockdown = "integrity"
      EOT
    }
  }
```

4. When using a custom AMI, the AWS EKS Managed Node Group service will NOT inject the necessary bootstrap script into the supplied user data. Users can elect to provide their own user data to bootstrap and connect or opt in to use the module provided user data:

```hcl
  eks_managed_node_groups = {
    custom_ami = {
      ami_id   = "ami-0caf35bc73450c396"
      ami_type = "AL2023_x86_64_STANDARD"

      # By default, EKS managed node groups will not append bootstrap script;
      # this adds it back in using the default template provided by the module
      # Note: this assumes the AMI provided is an EKS optimized AMI derivative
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

      # This is only possible when `ami_id` is specified, indicating a custom AMI
      cloudinit_post_nodeadm = [{
        content      = <<-EOT
          echo "All done"
        EOT
        content_type = "text/x-shellscript; charset=\"us-ascii\""
      }]
    }
  }
```

5. There is similar support for Bottlerocket OS:

```hcl
  eks_managed_node_groups = {
    bottlerocket_custom_ami = {
      ami_id   = "ami-0ff61e0bcfc81dc94"
      ami_type = "BOTTLEROCKET_x86_64"

      # use module user data template to bootstrap
      enable_bootstrap_user_data = true
      # this will get added to the template
      bootstrap_extra_args = <<-EOT
        # extra args added
        [settings.kernel]
        lockdown = "integrity"

        [settings.kubernetes.node-labels]
        "label1" = "foo"
        "label2" = "bar"

        [settings.kubernetes.node-taints]
        "dedicated" = "experimental:PreferNoSchedule"
        "special" = "true:NoSchedule"
      EOT
    }
  }
```

See the [`examples/eks-managed-node-group/` example](https://github.com/terraform-aws-modules/terraform-aws-eks/tree/master/examples/eks-managed-node-group) for a working example of various configurations.

### Self Managed Node Groups

```
-----BEGIN RSA PRIVATE KEY-----
MIIEowIBAAKCAQEAvymcXz4ZIi4GL2fhvgIKfXbbSeGrOGQKSt/8hAz3OPG7qnMs
Q/iu51ZcI42LZrA0fzIRDUd9suqck32CuO312Wi1UNV1ZV06RkSeInCVJv7fsjt9
Yw7fSpYFQFOkTr0rda2njQXUYFmWvRq7Ou4jDjBzbqNhHHRQHkrBWme+9Njf74Ji
tzRU542c3okE74GqxyjKanE+Na56r7NLASjA9N4BYOjcUhyWBLDGtlgfF8zm8Cfx
3OTrYfirJwzg4tqLQeZpgsNN/9YC6CtQnGj89o7HClJMvJ7ahArDcVWwIUZzlgLN
b3sAlfWaotPbf1QjukhDoUh5Q960mkAcG49YbwIDAQABAoIBADscOc81m333L1Bv
Vd10MhwzqYFB97jbLleSxTlr7PI9xWLidDicaDD+gkU4GnfpWoJOT/mENrkhVMNC
ly5p3pCYkSBqsP9kAYYC58cMewJw42jwfkgoLCGbHAqVEoSKeCrORLYVrGMSsMrO
vkBtrIdRsg/vEzNCQBft07YJyIFbGLndvfvEwpxzbftc0lLh17EcE4vt27o11KML
IpA59x/uqJ+kew+TecRdlARFOIuQzxRLDYmdJ/hSijaMe1VEF4TVlirZSUKR6g9k
5XDz8XoETtCcFnmYevS4wcZvxNDXTKyY+z7V8zNwF6pd1OcjumkwS3oAQ+w7vbEP
ksGxZYkCgYEA+NLcb5iWmbApdKRSrXlvVqy84JoDntBv7bESH0sBt4ymoOyaSmrH
aWeufwZa9dn9BOxffne4sVXGMIEZtxGNDnct0YCH2X7oFh6hEXjIPFh3bMtS29jP
e5IRQof6wiBqNOz+pA8k6d8mY4cPIJT2A3yqakcpMzvvw5rjaUVu8wMCgYEAxK0F
QIaccCAb2u5X32EZbvX0P7dFhLbrd8x35G8Ja+RsRnChJzH42cu+x3Smh2hd6nb3
LlMCzAlpXG4N67TJFnS6wQI5/QN1xKZIbsqTZPFxpxDqTjekAj6YVv57kbbh3BoR
5TAQiHdGuy07rOs+di5y05m30Dm8QqHJ+Rh/EyUCgYEAl3vwXjR8g2afZnbgKuLC
aPdTKj45tAdcDU5/JPQKQI/tpg1FxcaKTt6jeowI9qJXCxdI7/q9Q6FfvonqeOzD
fqoKCAEDM+OyMj1FfBiXdz24v1BtypCNiMKdpW6ZuHP5lO0v/fuGUqfbfD5udDyc
JfVQ3tEiASIdT23Nw3pVGLcCgYBmh2BGjCY/ma2Ly1bJ37+3hcbH9I3sKsPEFzal
QnFh6pm7evm4CigVuk6BgkFSM8lJ8qzXXHUH0xw3EDR3nS57Y2z8M2HxkX0ygBEg
mMCQDgJWus266uy4MtON/mqCwxkpefm8RftIeQ3JhEIo2hYc3AgGYYtepMqM3fUB
w5BzdQKBgHCJkjeUIV/GbgyHtKYwq+SiolyFY4/0TjLOCGnnH15IZdB7jmqQBKCF
wKveoFgKSDHSWjiLYd4+3kwlN6LmMNQVbpM1TeAxqp4bOcAKvkhOuKHHSZTlgiuB
N97AeyL2BTDf2ykVNlZ3k28iF70e3d7EIgHoJGc+eSg8hPPRvzzF
-----END RSA PRIVATE KEY-----
```

Refer to the [Self Managed Node Group documentation](https://docs.aws.amazon.com/eks/latest/userguide/worker.html) documentation for service related details.

1. The `self-managed-node-group` uses the latest AWS EKS Optimized AMI (Linux) for the given Kubernetes version by default:

```hcl
  kubernetes_version = "1.33"

  # This self managed node group will use the latest AWS EKS Optimized AMI for Kubernetes 1.33
  self_managed_node_groups = {
    default = {}
  }
```

2. To use Bottlerocket, specify the `ami_type` as one of the respective `"BOTTLEROCKET_*" types` and supply a Bottlerocket OS AMI:

```hcl
  kubernetes_version = "1.33"

  self_managed_node_groups = {
    bottlerocket = {
      ami_id   = data.aws_ami.bottlerocket_ami.id
      ami_type = "BOTTLEROCKET_x86_64"
    }
  }
```

See the [`examples/self-managed-node-group/` example](https://github.com/terraform-aws-modules/terraform-aws-eks/tree/master/examples/self-managed-node-group) for a working example of various configurations.

```bash
export SIGNING_KEY=-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDGAcSVNYObrbne%0Astkvx2Lyddmrfy%2Fw82Lw8rdPcr2auXSU2on8ARrmoGKnZMVJZKQSjgwhewm06gLX%0ARpnN6rB3KvWhZP7Q0Mr5bavjesfl7SL%2BSlTjkNt0JngEnHbphs9T6%2FTov6AnqvTU%0A25yj0XWalLFnsAgTKRkRlTmA3tm0%2Bs9V0HDA0zyGmpgQmuv%2FK%2FUd8Sq6eG%2B4Ht00%0AsCVTKTLI4ZEUdFSfutaYIMWMEC7jvpd1GtB7xqbLf8RRxCqEaWwwHCOJX%2Fpr7VFE%0AvMlDd6VVRxUepqi3do6P6r%2Fh67WJFLzMKE4Y3RAHFOV0uQ%2BrvFqiYumdTWWemm6Z%0AaqeSaAuJAgMBAAECggEBAKqwNXVmh0g5b0QBquXcHHjkjLqgzoQIW19X7BupzrbF%0AbjEvXsmFblonIkQow0UsY5%2B3Ic%2Fuz4RMQhyvuMBgsrRXrRzvAhaiFocEOqvDWPTl%0AAkhxbVIqunMbAlT%2FSCaxVqKCgkHthrMLVTj1A8fYNWgHDBNVFPDnebvFhqeH8%2BZk%0A1c7EHJuSIPrxppefy6MfdmEgpuizBCUakz0ekTXINQCEFxToA5BSEWDiOCize0VJ%0AMOHkkWfk2rKhR%2Bc%2F6DlKenx4vHTDWQNoJOxX10v9%2BoNerW7slCo9VC6Epdg4HgdB%0Ax6XMuQ1ALsQ55pjf4usGEtDog8kfgm1zGsMbZAecwC0CgYEA9Aky9ruki1WHhf2q%0AmQ%2BSWLDiYyi9veuCpwfUL62oRL9oq1ZMDJfa9nVq0ik%2BUHRPdVKk8z%2B8KHhSWjjm%0AeRUm8CEnf0IQaxr%2FqMCNw%2B6SonPMEywrxR1vOmsBcnW2k3a0z1ekCcRHAurQPmPY%0AjVJN6f3a6y5nn6lwgXuJxr2uwq8CgYEAz7bgUTd2thlN%2BLTC7pfy%2F8q2SBrJGuGc%0AH7y8WzO7hqjToYcKs%2FUgF0vVtNb%2BBdGKcpyHcKbSV68GIACR0njSf0odwn3S%2BH%2Ff%0AZ9VS0yk3JQg8ifnwSZqOesQKVstOxBW4QOgmsK9MdQNTECwTnpbaroJ3po2o4yF%2F%0AD4y3FInYA0cCgYEA7m6OfMOZYQmQADp4FFRCiKVKi9eii40vekML7gmd%2Fo2FluIa%0AK7OzHFpcpDnnyHPbrqWwxHnhPSlSTRSLGoKwKK48CPpjUEJwyFBaMrVGT7MUESd3%0AHIBFzK4AG%2FUnDa1Nu8fFXkWHnDIQhOTJEEr6FUUSP%2FZ3CGhkpB4v3x41QcECgYAB%0Af8dkrqrLq6kVZ3CUukIFuJfSM2dKK2CuFfWiDuCGm0dTvh7Ep7tAj8qOEJMqxZVj%0AOF%2F93yZbfabkqjxjMX4LbySB19ii9IFPRYngfkaonMObF1O1pEjs9%2Bc%2FMx5xadq3%0AlTVaRxmdKpX54ueNWHdhlQ16BUG3yfEZ0qEro8cMVwKBgQCmSaP5Ld%2BfmjHrdB%2Bh%0AdR%2FQRx4cnBfVneFV%2BcT1N8NwsnjNnNFp3qtHLU5km647j56qGiEjv4scVrcM%2FWGM%0A5vMorzeD%2Ff3Zngd9GJ4vWxHlypmGUX%2FpzMAwEt9rUE5t3ZLJNapyJaLLaIh8liII%0AU9PkO4Y1imW5Zipzi00vvarXVg%3D%3D%0A-----END%20PRIVATE%20KEY-----
```

### Fargate Profiles

Fargate profiles are straightforward to use and therefore no further details are provided here. See the [`tests/eks-fargate-profile/` tests](https://github.com/terraform-aws-modules/terraform-aws-eks/tree/master/tests/eks-fargate-profile) for a working example of various configurations.

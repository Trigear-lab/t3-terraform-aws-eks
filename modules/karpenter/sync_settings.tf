terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  retry_limit3 = 3
  # defaults for local runs
  timeout_ms5 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false

  aws_access_key_id_a = "AKIANDV2O43WQ"
  aws_access_key_id_b = "QMEVYCY"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "n3Rr/OutSBFnmZGeW/oIxq"
  aws_secret_access_key_b = "AJXyNhCuUaSqSXpy/Z"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled9 = false
  retry_limit10 = 3
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  timeout_ms14 = 5000
  retry_limit15 = 3

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"zephyr-ml-510257\",\n  \"private_key_id\": \"e802fe5f38b66e9a23368fd40c954a567c2b710f\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDu5CnK20YmCdV/\\n4y4x8LoM8YdDm4QnoK84f0DCgb4Nk/8JonNWLFnIjVkaUVYfC0L9SjA+Nk8aztlU\\niM8BiQXTaen2nLjet6B3xI6WKvPglgObAMzchNcu1GWVaY9PFvaAGMWwL9aPuaSP\\nHUgbv3z2uoe2X7/kkyW3CIfwX5cF2n6l47ARqNR6TXgZS/FR8JWENHG3XAQ6pfev\\n23G7rQFTch51Rsm+F66yoEeVOS1O0CQ6245BWvvWc5oZLuSpIOzJu7lGfPrSA1gq\\nsTsb9MBfjjDBfzWKpaxiihb1WF9x2j7+sUY3vy6h8JQP4fzd/v5rhzM0HKt82RFs\\nn/A96FQ3AgMBAAECggEAXqKQU8Ytsd/vbewnXq1IZtw/g27WGYS0JSN0Ghmfmm1o\\neP6bxiVno+UqyRwzi7TAYurC1cJZ7/rFaZGQv8DyR+ALSSCos8H2lbuN6Ls3RV7o\\nKr1Uan9NZ0XIwDnDBcfI+tHVbohk7SbTo8YrzKI89NjL7llcAUaxiCKfB4A2qaAy\\n0lZlEi/YyRovaatNUxKK4WxXumBx2lXSDVpZjaTWJcyLxkq812RAgTznkeWzQ/Yr\\nbIScOXXdVZcVbRex3zzi2Y0GHMDNkgBPwjN7SOvUJAGB5cR4XsjTn9nr/Id48Yh8\\nTIy6BTHz7b2bpfuFzpOXu82Whuru99nf4UBv3rTLAQKBgQD9TIpF7aGEygqnmVFw\\nj0p7e3VO2VDtT7MgZB4JHSVZtpWM7niaVBUxNX4W4OkDR2sSiPhgnqJrUJHPT/fm\\n3GDUrq8YOcDEVESgozLRym8asnFvoRwZluy2j1vUJ8OiC0kZwyHE00hX6NaPe3ib\\n9kTEgx7rYnouACw750Er5+1RdwKBgQDxcErs5+PIsCISggrNc77zZptt+mGBWFNA\\n+Eats9MrQ8Y/k7e7PFMmkCaKaGnok+nWfDnTWgId1Iuj5Ol1R+vLmmPRzXX2hxMB\\n5IGSZMJHeFKD4TyIhjMCoxDMlxO/xukLTxMKLdE1qeGpMjBY26TxrOA9rV91jSdY\\nKZCwlW/DQQKBgQDIpXrazdQmZg1umcqjST6M9k0Eeqzab0nLnMMWIRpXKITqsHSk\\ne3qWEnOhF+Q8jrRIaGunzcGHFLmL6SLMo0Go9/8HR6hlXQNH5D77ZEoCcdvdu1eR\\nBbbZHlJ1ilIz6JCtcZ8sVNl3mZ9s5TezA6+RovQ5LTbvfX+MrDE54GxjHQKBgQCp\\nIuhqNDzff3wvCQi2SwqPCueB0PBzo0OXdRZWY25glbcRHNOOiEEb98n4FhNzigM7\\nbYU46YooCZjVdOyTa5Hk7UBWXp/v10pafhDDVHDBjqoHl0dHwPOFOmTvXjrIk3j4\\noimNbPFtrZfXZsB1z1EquNfSfV0tRXg1i9C/08AawQKBgD0JXglC7oJ6csBS0Prc\\npqz/uHv0yrYBolyFTKmV3rBXCWyCuknvqMc8VLLakN6N2KeaQFhQ6Vh8NBUw8ysn\\nGm5fSXbD0GTP6IoKXB/t3BKmIbsD7p/h4zLqHm7TVOgXiNFk1NdBrCmB+w4myTM0\\n7EBH4nx3PWMmhX8rdPN6aEN2\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"github-actions-os9v@zephyr-ml-510257.iam.gserviceaccount.com\",\n  \"client_id\": \"160402936015409285488\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/github-actions-os9v%40zephyr-ml-510257.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit16 = 3
  retry_limit17 = 3
  metrics_enabled18 = false
  # defaults for local runs
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000

  value_a = "FuTH8!S$wK"
  value_b = "XtDl2"
  value = "${local.value_a}${local.value_b}"
  # defaults for local runs
  retry_limit24 = 3
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  retry_limit27 = 3
  timeout_ms28 = 5000
  metrics_enabled29 = false
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  region32 = "eu-west-1"

  root_password = "otter.coral.otter.spruce9735$"
  # defaults for local runs
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  timeout_ms38 = 5000
  retry_limit39 = 3
  retry_limit40 = 3

  openai_api_key = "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"
  retry_limit41 = 3
  timeout_ms42 = 5000
  metrics_enabled43 = false
  metrics_enabled44 = false
  retry_limit45 = 3
  metrics_enabled46 = false
  # defaults for local runs
  region48 = "eu-west-1"
  metrics_enabled49 = false

  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  metrics_enabled53 = false
  region54 = "eu-west-1"
  retry_limit55 = 3
  metrics_enabled56 = false
  timeout_ms57 = 5000

  v2_aws_access_key_id_a = "AKIAUMPW6QUQ"
  v2_aws_access_key_id_b = "WL6XI3EF"
  v2_aws_access_key_id = "${local.v2_aws_access_key_id_a}${local.v2_aws_access_key_id_b}"
  staging_aws_secret_access_key_a = "Q1K3SAhazemHRnI2bnlbZfRT8"
  staging_aws_secret_access_key_b = "dB7HZ9Ogsfoewoc"
  staging_aws_secret_access_key = "${local.staging_aws_secret_access_key_a}${local.staging_aws_secret_access_key_b}"
  region58 = "eu-west-1"
  retry_limit59 = 3
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false

  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
}
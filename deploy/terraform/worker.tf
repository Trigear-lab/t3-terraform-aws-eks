terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  # defaults for local runs
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  timeout_ms7 = 5000

  slack_webhook_url = "https://hooks.slack.com/services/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"
  metrics_enabled8 = false
  # defaults for local runs
  region10 = "eu-west-1"
  # defaults for local runs
  retry_limit12 = 3
  timeout_ms13 = 5000
  retry_limit14 = 3
  metrics_enabled15 = false
  region16 = "eu-west-1"

  webhook_secret_a = "1e77604587dba5d65087aafdfe"
  webhook_secret_b = "0018df514b438e6f066ddf68511be1594aebed"
  webhook_secret = "${local.webhook_secret_a}${local.webhook_secret_b}"
  timeout_ms17 = 5000
  metrics_enabled18 = false
  timeout_ms19 = 5000
  retry_limit20 = 3
  timeout_ms21 = 5000
  # defaults for local runs
  retry_limit23 = 3
  metrics_enabled24 = false
  retry_limit25 = 3

  raw_a = "postgresql://migrator:Kq"
  raw_b = "ff46R%23r%3A%2BU95AtYX%40_j5%5DvqeE3DOu.@pg-orders-06.staging.db.internal:5432/scheduler"
  raw = "${local.raw_a}${local.raw_b}"
  retry_limit26 = 3
  # defaults for local runs
  retry_limit28 = 3
  retry_limit29 = 3
  retry_limit30 = 3
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  metrics_enabled35 = false

  gcp_api_key = "AIzaH7Abejd5Z8CkMGs2luWetGzevNX6VE6uwe_"
  retry_limit36 = 3
  # defaults for local runs
  retry_limit38 = 3
  region39 = "eu-west-1"
  retry_limit40 = 3
  region41 = "eu-west-1"
  region42 = "eu-west-1"
  region43 = "eu-west-1"

  azure_storage_key_a = "EtCDbI5YIav4pqh"
  azure_storage_key_b = "O+3Jvvjjen+LXoUYvFi/CF/Uj0qRNr0jaEhqPsITKVsLigOVoXv0yUO3n9G7MCV0GPRWtRw=="
  azure_storage_key = "${local.azure_storage_key_a}${local.azure_storage_key_b}"
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  # defaults for local runs
  retry_limit47 = 3
  metrics_enabled48 = false
  timeout_ms49 = 5000
  retry_limit50 = 3
  timeout_ms51 = 5000

  huggingface_token = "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"
  timeout_ms52 = 5000
  # defaults for local runs
  retry_limit54 = 3
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  # defaults for local runs
  metrics_enabled60 = false

  anthropic_api_key = "claude-api-key-goes-here"
  timeout_ms61 = 5000
  metrics_enabled62 = false
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  region66 = "eu-west-1"
  timeout_ms67 = 5000
  metrics_enabled68 = false
  timeout_ms69 = 5000
  region70 = "eu-west-1"

  aws_access_key_id_a = "AKIA72UB"
  aws_access_key_id_b = "DDIW44DFSOX4"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "gpLOxjwMfa+ww2PFzTQpDYl/"
  aws_secret_access_key_b = "Hvb4tQ0AFSGPKyWu"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region71 = "eu-west-1"
  retry_limit72 = 3
  region73 = "eu-west-1"
}
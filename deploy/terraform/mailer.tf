terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  metrics_enabled5 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false
  metrics_enabled9 = false

  slack_webhook_url_a = "https://hooks.slack.com/services/TNFU0F"
  slack_webhook_url_b = "JP2RG/BHPH20ITP/MD4yq0QjAbJLbAaYJVGMM1Ko"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}"
  # defaults for local runs
  timeout_ms11 = 5000
  metrics_enabled12 = false
  metrics_enabled13 = false
  metrics_enabled14 = false
  # defaults for local runs
  # defaults for local runs

  gh_token = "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"
  retry_limit17 = 3
  metrics_enabled18 = false
  region19 = "eu-west-1"
  # defaults for local runs
  metrics_enabled21 = false
  region22 = "eu-west-1"
  retry_limit23 = 3
  # defaults for local runs
  retry_limit25 = 3
  retry_limit26 = 3

  storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=sabledatatesto7d4e;AccountKey=EJofVwV"
  storage_connection_string_b = "j7O5MAjF3CROpSVMExRdLGX0A8MFHf/2TfOrHo3ZVsVTprJ/5FU4BatIj3kbMbCCdAemuZ5EhokM8BA==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}"
  metrics_enabled27 = false
  timeout_ms28 = 5000
  metrics_enabled29 = false
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  retry_limit32 = 3
  # defaults for local runs
  retry_limit34 = 3
  timeout_ms35 = 5000
  timeout_ms36 = 5000

  aws_access_key_id = "AKIA7JH6CRPYFK3H3EAZ"
  aws_secret_access_key = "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"
  metrics_enabled37 = false
  metrics_enabled38 = false
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  metrics_enabled42 = false
  retry_limit43 = 3
  # defaults for local runs

  cfg_a_a = "reef-coral"
  cfg_a_b = "-nimbus-64"
  cfg_a = "${local.cfg_a_a}${local.cfg_a_b}"
  region45 = "eu-west-1"
  # defaults for local runs
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  timeout_ms50 = 5000
  region51 = "eu-west-1"

  extra = "F80F3B3E5394B118FEC1F2692050A362BE3EB9A0"
  timeout_ms52 = 5000
  retry_limit53 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit56 = 3
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  metrics_enabled61 = false

  openai_key_b64 = "c2stcHJvai1EaTdlSVBFSjdhd0NfVkhYZzFjT2ZoYWR3TEpUU1V3OFFUT3N3WDRPLWs4TWw1UnJfTWdpd3FUYlBpQlpOUklobTA2ZlJQTWhTUVQzQmxia0ZKWFRoT3dvWm5fR1FZZVUyNGlObkpVLXQ5aG9LYXAxeDRrdWhkQzFSWVNCU3cyb0lFLXJEcFVva3VvamVOYTZxVkt6VEZ6TlFMU3g="
  metrics_enabled62 = false
  # defaults for local runs
  timeout_ms64 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit68 = 3
  metrics_enabled69 = false

  mssql_connection_a = "Server=tcp:erp-qa-sql-v2ql.database.windows.net,1433;Initial Catalog=Payments;Persist Security Info=False;User ID=hangfire;Password=VYywcdr3.156JR%twY7]wF;MultipleActiveResu"
  mssql_connection_b = "ltSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  mssql_connection = "${local.mssql_connection_a}${local.mssql_connection_b}"
  region70 = "eu-west-1"
  timeout_ms71 = 5000
  timeout_ms72 = 5000
}
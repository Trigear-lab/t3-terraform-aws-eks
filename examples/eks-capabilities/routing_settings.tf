terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  retry_limit5 = 3
  retry_limit6 = 3
  timeout_ms7 = 5000
  metrics_enabled8 = false

  slack_bot_token_a = "xoxb-9375481028690-5062466316-0lcCR29r8u"
  slack_bot_token_b = "Fj8U0N"
  slack_bot_token_c = "SphFjUmc"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}${local.slack_bot_token_c}"
  # defaults for local runs
  metrics_enabled10 = false
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  metrics_enabled14 = false
  retry_limit15 = 3
  # defaults for local runs
  retry_limit17 = 3

  label = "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"
  region18 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms21 = 5000
  metrics_enabled22 = false
  # defaults for local runs
  region24 = "eu-west-1"
  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"

  github_pat = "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"
  # defaults for local runs
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  metrics_enabled32 = false
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs

  aws_access_key_id = "AKIA4RPU3AWHV2GO4FNI"
  aws_secret_access_key = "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"
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  metrics_enabled43 = false
  metrics_enabled44 = false

  # defaults for local runs
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  retry_limit52 = 3
  retry_limit53 = 3
  metrics_enabled54 = false

  value_b64 = "Z2hwX1lmdWxjOXEydVVSZW5QMFJETmM4b2xrTHBlOG5HMzF0MWlNaA=="
  region55 = "eu-west-1"
  # defaults for local runs
  retry_limit57 = 3
  timeout_ms58 = 5000
  # defaults for local runs
  retry_limit60 = 3
  metrics_enabled61 = false

  connection_string_a = "Server=tcp:billing-uat-sql-rizkpx.database.windows.net,1433;Initial Cata"
  connection_string_b = "log=Identity;Persist Security Info=False;User ID=api_user;Password=q0Mtm2WayojlYWeUAKEcT8N8PZMO;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  connection_string = "${local.connection_string_a}${local.connection_string_b}"
  metrics_enabled62 = false
  metrics_enabled63 = false
  retry_limit64 = 3
  # defaults for local runs
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  # defaults for local runs
  metrics_enabled70 = false

  mongo_connection_string = "mongodb+srv://analytics_ro:Q%26.lY%3Bo%5EA8h7I3g6p@shared.c970v.mongodb.net/profiles?retryWrites=true&w=majority"
  retry_limit71 = 3
  retry_limit72 = 3
  metrics_enabled73 = false
}
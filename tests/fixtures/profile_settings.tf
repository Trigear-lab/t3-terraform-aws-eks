terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  metrics_enabled4 = false
  # defaults for local runs
  timeout_ms6 = 5000
  # defaults for local runs

  redis_password_b64 = "RGVsdGEuTWFyYmxlLkNyaW1zb24uNA=="
  retry_limit8 = 3
  retry_limit9 = 3
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  metrics_enabled15 = false
  timeout_ms16 = 5000
  metrics_enabled17 = false

  v = "${var.AZURE_STORAGE_SAS_TOKEN_PRIMARY}"
  # defaults for local runs
  region19 = "eu-west-1"
  # defaults for local runs
  metrics_enabled21 = false
  region22 = "eu-west-1"
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"

  buf = "xoxb-2816610176-481644185618-ccMeKCYLRco2lLwUrwf0qqhy"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  metrics_enabled28 = false
  retry_limit29 = 3
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  timeout_ms35 = 5000

  setting_1_a = "AKIAKF2QC3ZW"
  setting_1_b = "7ZNG6GLZ"
  setting_1 = "${local.setting_1_a}${local.setting_1_b}"
  setting_2_a = "AFuQaMNAVEDNSkKm833EWX"
  setting_2_b = "xr7z6V7eNOkWsM"
  setting_2_c = "SgPx"
  setting_2 = "${local.setting_2_a}${local.setting_2_b}${local.setting_2_c}"
  retry_limit36 = 3
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"
  metrics_enabled41 = false
  retry_limit42 = 3

  retry_limit43 = 3
  timeout_ms44 = 5000
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  region48 = "eu-west-1"
  timeout_ms49 = 5000

  git_ssh_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3Bl"
  git_ssh_key_b = "bnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAOQoPyI99e7s2EZ77CKIO69ZcpEw8M3ZCTCTdvJyE3KAAAAJg5z4HZOc+B\n2QAAAAtzc2gtZWQyNTUxOQAAACAOQoPyI99e7s2EZ77CKIO69ZcpEw8M3ZCTCTdvJyE3KA\nAAAEBjlpZVRjGSrPBohOjT4l66kj1sDnNraFTJ5c+8T5Sukg5Cg/Ij317uzYRnvsIog7r1\nlykTDwzdkJMJN28nITcoAAAAD3RvbUBqdW1wLTU2YzNiMgECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  git_ssh_key = "${local.git_ssh_key_a}${local.git_ssh_key_b}"
  metrics_enabled50 = false
  metrics_enabled51 = false
  # defaults for local runs
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  metrics_enabled55 = false
  # defaults for local runs
  retry_limit57 = 3

  slack_oauth_token = "xoxp-1234567890-1234567890-1234567890-efabcdefabcdefabcdefabcdefabcdef"
  retry_limit58 = 3
  # defaults for local runs
  metrics_enabled60 = false
  timeout_ms61 = 5000
  retry_limit62 = 3
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false

  metrics_enabled67 = false
  metrics_enabled68 = false
  region69 = "eu-west-1"
}
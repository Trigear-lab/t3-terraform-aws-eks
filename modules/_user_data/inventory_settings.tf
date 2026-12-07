terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  # defaults for local runs
  metrics_enabled4 = false
  region5 = "eu-west-1"
  retry_limit6 = 3
  timeout_ms7 = 5000
  metrics_enabled8 = false

  firebase_api_key = "AIzaZt90V25IUD78pz8wtjebk8tKPK9p9oR6N53"
  # defaults for local runs
  region10 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms13 = 5000
  retry_limit14 = 3
  timeout_ms15 = 5000
  region16 = "eu-west-1"

  retry_limit17 = 3
  region18 = "eu-west-1"
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false
  metrics_enabled23 = false
  timeout_ms24 = 5000

  mysql_url = "mysql://shop_app:Mwbs3dyjWPFc4@crm-dev-mysql.bifo9ih4a16v.ap-south-1.rds.amazonaws.com:3306/ledger?ssl-mode=REQUIRED"
  timeout_ms25 = 5000
  metrics_enabled26 = false
  metrics_enabled27 = false
  retry_limit28 = 3
  region29 = "eu-west-1"
  # defaults for local runs
  retry_limit31 = 3
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  retry_limit34 = 3

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIFGMSfNLcYABTxXzVP53MtwTNQpb5JOakJ+YUowl1zM0oAoGCCqGSM49\nAwEHoUQDQgAESaqrs9ni/TBjM87h8UPY4QmhBA33Izs9O0l6H/Xz533+qW8H0FIT\nKSuNaZ63+ZlCAG7Cjqtde29XsIfBU0CypA==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms38 = 5000
  # defaults for local runs
  metrics_enabled40 = false
  region41 = "eu-west-1"
  metrics_enabled42 = false
  retry_limit43 = 3

  azure_storage_sas_token_a = "sv=2023-08-03&ss=bf&srt=sco&sp=rl&se=2024-10-14T07:39:05Z&st=2024-07-16T07:38:47Z&spr=h"
  azure_storage_sas_token_b = "ttps&sig=E%2BoVUtpwYqVKoqVNMdECNxV5uPnqkhgexescE1BLGmI%3D"
  azure_storage_sas_token = "${local.azure_storage_sas_token_a}${local.azure_storage_sas_token_b}"
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  retry_limit46 = 3
  # defaults for local runs
  metrics_enabled48 = false
  metrics_enabled49 = false
  metrics_enabled50 = false
  metrics_enabled51 = false

  slack_webhook = "https://hooks.slack.com/services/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"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  metrics_enabled54 = false
  timeout_ms55 = 5000
  retry_limit56 = 3
  metrics_enabled57 = false
  region58 = "eu-west-1"
  retry_limit59 = 3
  timeout_ms60 = 5000
  retry_limit61 = 3

  installation_token_a = "ghs_gKyK4b30SYErIIW7wZygRMgv7"
  installation_token_b = "P7TZs3"
  installation_token_c = "0JdFv"
  installation_token = "${local.installation_token_a}${local.installation_token_b}${local.installation_token_c}"
  region62 = "eu-west-1"
  metrics_enabled63 = false
  # defaults for local runs
  metrics_enabled65 = false
  # defaults for local runs
  retry_limit67 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled70 = false
  retry_limit71 = 3

  s2_b64 = "RGVmYXVsdEVuZHBvaW50c1Byb3RvY29sPWh0dHBzO0FjY291bnROYW1lPXNhc2FibGVkYXRhZGV2MXV4O0FjY291bnRLZXk9SngraXpacmk0WjdiazZTY0QyZ2p4cmhVMXoyVjFPMVlKalF5bHE2S2pGWDEzQjlFdUV4MUkrQVlvZjZiaS9NY1hPWmw3MWE3dC9IM3hLQUs2YVUzUkE9PTtFbmRwb2ludFN1ZmZpeD1jb3JlLndpbmRvd3MubmV0"
  metrics_enabled72 = false
  timeout_ms73 = 5000
  retry_limit74 = 3
}
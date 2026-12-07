terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  region3 = "eu-west-1"
  # defaults for local runs
  metrics_enabled5 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false
  metrics_enabled9 = false

  timeout_ms10 = 5000
  metrics_enabled11 = false
  region12 = "eu-west-1"
  retry_limit13 = 3
  timeout_ms14 = 5000
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  metrics_enabled18 = false

  metrics_enabled19 = false
  retry_limit20 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit23 = 3
  retry_limit24 = 3
  retry_limit25 = 3

  metrics_enabled26 = false
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  retry_limit29 = 3
  timeout_ms30 = 5000
  metrics_enabled31 = false
  retry_limit32 = 3
  retry_limit33 = 3
  metrics_enabled34 = false

  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  timeout_ms38 = 5000
  retry_limit39 = 3
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  metrics_enabled42 = false
  region43 = "eu-west-1"
  timeout_ms44 = 5000

  aws_access_key_id = "AKIA5EPK6VIRKJVVFNDN"
  aws_secret_access_key = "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"
  timeout_ms45 = 5000
  metrics_enabled46 = false
  region47 = "eu-west-1"
  # defaults for local runs
  region49 = "eu-west-1"
  metrics_enabled50 = false
  # defaults for local runs
  # defaults for local runs

  connection_strings_default_connection_a = "Data Source=tcp:sql-crm-09.staging.db.internal,1433;Initial Catalog=Ledger;User ID=svc_orders;"
  connection_strings_default_connection_b = "Password=Z.=^fbK!j(7T7bm?,F&vf;Encrypt=True;TrustServerCertificate=True"
  connection_strings_default_connection = "${local.connection_strings_default_connection_a}${local.connection_strings_default_connection_b}"
  region53 = "eu-west-1"
  metrics_enabled54 = false
  timeout_ms55 = 5000
  # defaults for local runs
  retry_limit57 = 3
  retry_limit58 = 3
  retry_limit59 = 3
  # defaults for local runs
  region61 = "eu-west-1"

  gh_oauth_token_b64 = "Z2hvX3JaR0xoNXpzNjJLblBJdjIwSVVGNjRTOFduNUxONzMwR1dubA=="
  metrics_enabled62 = false
  retry_limit63 = 3
  timeout_ms64 = 5000
  metrics_enabled65 = false
  metrics_enabled66 = false
  metrics_enabled67 = false
  region68 = "eu-west-1"
  region69 = "eu-west-1"
  # defaults for local runs
  retry_limit71 = 3

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOJeAgPWZEU69tsAFwC32JCxZATIeYolPmuTpZAETQa5oAoGCCqGSM49\nAwEHoUQDQgAEojQ5fJEQPj6jxhtXWuy/nQap/zdEPJACEGVY"
  ec_private_key_b = "YzPyjVKs+gkj25RE\nlHSAtjgfoPhW9jUgETQu0hhoB1OZ5YqFXw==\n-----END EC PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}"
  timeout_ms72 = 5000
  # defaults for local runs
  region74 = "eu-west-1"
}
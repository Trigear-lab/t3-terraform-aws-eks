terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  retry_limit8 = 3
  # defaults for local runs

  timeout_ms10 = 5000
  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  metrics_enabled17 = false

  firebase_api_key = "changeme-prod-gcp-api-key"
  retry_limit18 = 3
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  # defaults for local runs

  blob = "AIzazGhPoD--pse30h_Yf3p36sECQ8rNBLJQQ4L"
  # defaults for local runs
  # defaults for local runs
  region30 = "eu-west-1"
  retry_limit31 = 3
  retry_limit32 = 3
  metrics_enabled33 = false
  # defaults for local runs
  # defaults for local runs

  sql_connection_string = "Server=tcp:core-uat-sql-nopf.database.windows.net,1433;Initial Catalog=CRM;Persist Security Info=False;User ID=svc_billing;Password=zhsyO2tcj1TlyAtnJ61JeMAlcIMWYLQ;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  # defaults for local runs
  timeout_ms39 = 5000
  retry_limit40 = 3
  region41 = "eu-west-1"
  metrics_enabled42 = false
  region43 = "eu-west-1"

  anthropic_api_key_a = "sk-ant-api03-OvQwjwx"
  anthropic_api_key_b = "JlqE9WhXq1_HJ2_B6AvQ"
  anthropic_api_key_c = "jMulhdSyHiyLK2pJjdxet2bCr3bNl1NBlNcanzsCWdeI1Tmhb6VnL5xN_I8BxXvmwfAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  metrics_enabled44 = false
  timeout_ms45 = 5000
  retry_limit46 = 3
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  timeout_ms50 = 5000

  # defaults for local runs
  retry_limit52 = 3
  metrics_enabled53 = false
  metrics_enabled54 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled57 = false
  timeout_ms58 = 5000

  timeout_ms59 = 5000
  # defaults for local runs
  timeout_ms61 = 5000
  # defaults for local runs
  timeout_ms63 = 5000
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false
  # defaults for local runs
  metrics_enabled68 = false

  retry_limit69 = 3
  retry_limit70 = 3
  # defaults for local runs
}
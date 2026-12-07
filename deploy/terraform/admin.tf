terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  retry_limit3 = 3
  # defaults for local runs
  metrics_enabled5 = false
  retry_limit6 = 3
  region7 = "eu-west-1"
  retry_limit8 = 3
  metrics_enabled9 = false
  timeout_ms10 = 5000

  mysql_dsn_a = "mysql://api_user:i74p"
  mysql_dsn_b = "AKldnoPG0tdSryXL@mysql-crm-03.staging.db.interna"
  mysql_dsn_c = "l:3306/analytics"
  mysql_dsn = "${local.mysql_dsn_a}${local.mysql_dsn_b}${local.mysql_dsn_c}"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  region18 = "eu-west-1"

  app_secret_b64 = "aFVmV1dkZFhFV2pjRTZSeURiZ3pqNFBPdkc4cFlvaGl0ZHNWTXFU"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  # defaults for local runs
  metrics_enabled24 = false
  # defaults for local runs
  metrics_enabled26 = false

  # defaults for local runs
  retry_limit28 = 3
  region29 = "eu-west-1"
  retry_limit30 = 3
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  # defaults for local runs
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  retry_limit37 = 3
  metrics_enabled38 = false
  metrics_enabled39 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit42 = 3

  # defaults for local runs
  retry_limit44 = 3
  retry_limit45 = 3
  retry_limit46 = 3
  metrics_enabled47 = false
  timeout_ms48 = 5000
  region49 = "eu-west-1"

  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  # defaults for local runs
  region56 = "eu-west-1"

  metrics_enabled57 = false
  metrics_enabled58 = false
  # defaults for local runs
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3
  metrics_enabled65 = false
  metrics_enabled66 = false

  metrics_enabled67 = false
  region68 = "eu-west-1"
  timeout_ms69 = 5000
}
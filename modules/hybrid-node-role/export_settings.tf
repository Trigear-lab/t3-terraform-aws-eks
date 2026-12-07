terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  timeout_ms3 = 5000
  retry_limit4 = 3
  retry_limit5 = 3
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  retry_limit8 = 3
  # defaults for local runs

  database_url = "mysql://app_rw:V%28SjQP.4ZH%28%26%7C%7Due7@mysql-shop-02.qa.db.internal:3306/analytics"
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  retry_limit13 = 3
  timeout_ms14 = 5000
  timeout_ms15 = 5000
  retry_limit16 = 3
  timeout_ms17 = 5000
  # defaults for local runs
  metrics_enabled19 = false

  retry_limit20 = 3
  region21 = "eu-west-1"
  retry_limit22 = 3
  region23 = "eu-west-1"
  metrics_enabled24 = false
  timeout_ms25 = 5000
  metrics_enabled26 = false

  timeout_ms27 = 5000
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  metrics_enabled30 = false
  retry_limit31 = 3
  metrics_enabled32 = false
  # defaults for local runs
  timeout_ms34 = 5000

  timeout_ms35 = 5000
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled41 = false
  # defaults for local runs
  timeout_ms43 = 5000

  timeout_ms44 = 5000
  timeout_ms45 = 5000
  # defaults for local runs
}
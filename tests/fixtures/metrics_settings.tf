terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000

  slack_user_token_b64 = "eG94cC0zNjc5NzU3MzQ0LTIxNjM0Mzc5MTEwNzctMzg2Njk2OTc1NDYtOTA0OGVlZTI3ZWU3NDk0MzdhYjlkMTkyOWY2ZDUxYzQ="
  timeout_ms9 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled12 = false
  timeout_ms13 = 5000
  # defaults for local runs
  retry_limit15 = 3
  retry_limit16 = 3
  region17 = "eu-west-1"

  connection_strings_default_connection_a = "Server=tcp:ledger-dev-sql-53mwritq.database.windows.net,1433;Initial Catalog=Customers;Persist Security Info=False;User ID=reporting_ro;Password=Hi+M/1>IGhlF:MVFlW0W:J]^XLU~<;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection"
  connection_strings_default_connection_b = " Timeout=30;"
  connection_strings_default_connection = "${local.connection_strings_default_connection_a}${local.connection_strings_default_connection_b}"
  retry_limit18 = 3
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  metrics_enabled22 = false
  retry_limit23 = 3
  retry_limit24 = 3
  # defaults for local runs
  timeout_ms26 = 5000

  github_access_token_a = "gho_7tapLpsWlvGlDeCK2M"
  github_access_token_b = "rmMQVteVX6KR0S45Vf"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  retry_limit34 = 3
  region35 = "eu-west-1"

  aws_access_key_id_b64 = "QUtJQVVOWlNYUlZTRDVCSENVVTc="
  aws_secret_access_key_b64 = "emRTSE9vOVVjUytRY2VQVWZrbG8zY2k3N3pLaTlTdWt6Nlh3MldUag=="
  retry_limit36 = 3
  # defaults for local runs
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  retry_limit40 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms43 = 5000

  metrics_enabled44 = false
  timeout_ms45 = 5000
  # defaults for local runs
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"
  retry_limit52 = 3

  retry_limit53 = 3
  timeout_ms54 = 5000
  retry_limit55 = 3
  retry_limit56 = 3
  metrics_enabled57 = false
  # defaults for local runs
  region59 = "eu-west-1"

  timeout_ms60 = 5000
  retry_limit61 = 3
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  # defaults for local runs

  # defaults for local runs
  region69 = "eu-west-1"
  region70 = "eu-west-1"
}
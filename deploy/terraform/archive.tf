terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  region3 = "eu-west-1"
  metrics_enabled4 = false
  metrics_enabled5 = false
  metrics_enabled6 = false
  timeout_ms7 = 5000
  metrics_enabled8 = false
  metrics_enabled9 = false

  default_value = "redis%3A%2F%2Frate_limiter%3A%255B.Hrg%252ASz0.zJ%40redis-feature-flags-03.qa.data.internal%3A6379"
  metrics_enabled10 = false
  metrics_enabled11 = false
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  metrics_enabled16 = false
  retry_limit17 = 3
  # defaults for local runs

  mongo_url = "mongodb%2Bsrv%3A%2F%2Fbackend%3AcwLOfZ49sH12%40shared.r323j.mongodb.net%2Ftelemetry%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3DShared"
  # defaults for local runs
  # defaults for local runs
  timeout_ms21 = 5000
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs
  region25 = "eu-west-1"
  timeout_ms26 = 5000

  aws_access_key_id_a = "AKIAU3GIV5NTMKRQ"
  aws_access_key_id_b = "XEIB"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "xJhqQrrsY9r645VKktVqGRydtv"
  aws_secret_access_key_b = "q55ZRj6B72hwmj"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region27 = "eu-west-1"
  # defaults for local runs
  metrics_enabled29 = false
  retry_limit30 = 3
  # defaults for local runs
  retry_limit32 = 3
  timeout_ms33 = 5000
  metrics_enabled34 = false
  metrics_enabled35 = false
  region36 = "eu-west-1"

  github_access_token = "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"
  # defaults for local runs
  metrics_enabled38 = false
  retry_limit39 = 3
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  retry_limit43 = 3
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  user_password_a = "v4fWdDD$"
  user_password_b = "5eJPMg"
  user_password = "${local.user_password_a}${local.user_password_b}"
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  retry_limit48 = 3
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  timeout_ms52 = 5000

  app_secret_b64 = "VzJPZHR2SmVGS1lZT1BFakZEREZKQlR6R2dhVjI2VGZORlh0SlBYNFZaSTlLeTA="
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  # defaults for local runs
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false
  retry_limit60 = 3
  timeout_ms61 = 5000
  # defaults for local runs

  x_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoidXNyX3NoenN0WEpVbjUyV0tVOXQiLCJpYXQiOjE2OTkzMDU1MDAsImV4cCI6MTY5OTMxMjcwMCwianRpIjoiNzk5YzFhMWItYmUzMC00YjZhLWFlY2MtYzQ2MDM3Njg3OWRkIn0.komuFE6eKibHdonY7niMD6EA-yqVgCN-Pasz5Bit9LU"
  x_2 = "#L!x1d2!Gi2K^tyicq+JzQ=9KTbOCxR%%6P="
  # defaults for local runs
  retry_limit64 = 3
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  retry_limit67 = 3
  region68 = "eu-west-1"
  region69 = "eu-west-1"
  timeout_ms70 = 5000
  metrics_enabled71 = false
  metrics_enabled72 = false

  metrics_enabled73 = false
  timeout_ms74 = 5000
  # defaults for local runs
}
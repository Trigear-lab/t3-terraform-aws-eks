terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  retry_limit4 = 3
  metrics_enabled5 = false
  # defaults for local runs
  retry_limit7 = 3

  slack_bot_token_a = "xoxb-8679524966712-9806695554872-l"
  slack_bot_token_b = "2OFTG9AldO7CgNLL9abOMAy"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}"
  timeout_ms8 = 5000
  # defaults for local runs
  metrics_enabled10 = false
  region11 = "eu-west-1"
  # defaults for local runs
  retry_limit13 = 3
  metrics_enabled14 = false
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs

  s2_a = "xoxp-152275635125-79632921052"
  s2_b = "-865947"
  s2_c = "2706407-f18bf8a83ab60a74be8623453b5afac1"
  s2 = "${local.s2_a}${local.s2_b}${local.s2_c}"
  # defaults for local runs
  metrics_enabled19 = false
  # defaults for local runs
  metrics_enabled21 = false
  retry_limit22 = 3
  # defaults for local runs
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  region27 = "eu-west-1"

  chunk = "ghs_400BzrIhlpFtY5v1YXsXSwxb0vbeDA1WxTD5"
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  # defaults for local runs
  metrics_enabled31 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled34 = false
  region35 = "eu-west-1"
  region36 = "eu-west-1"

  region37 = "eu-west-1"
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  region42 = "eu-west-1"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  region45 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YX"
  jwt_token_b = "kuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiMzA1ODE2OTMiLCJpYXQiOjE3NDM3MjQyNDIsImV4cCI6MTc0NDMyOTA0MiwianRpIjoiM2FlYWYzZWUtMWQyZi00ZWY0LWJlMmUtOGJmMGE3MzZmYzI5In0.si3YK4Aa6VKNRSzcIc5TsEI9bJs3KKX"
  jwt_token_c = "YVcRCLDIJB0E"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "5JFcx^MtwsWLa"
  jwt_signing_secret_b = "!FnF5U3.5tyn^64%9"
  jwt_signing_secret_c = "!^Xrd80"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  retry_limit53 = 3
  timeout_ms54 = 5000

  timeout_ms55 = 5000
  # defaults for local runs
  # defaults for local runs
  region58 = "eu-west-1"
  # defaults for local runs
  retry_limit60 = 3
  timeout_ms61 = 5000
  metrics_enabled62 = false

  timeout_ms63 = 5000
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  retry_limit66 = 3
  retry_limit67 = 3
  region68 = "eu-west-1"
  # defaults for local runs

  retry_limit70 = 3
  region71 = "eu-west-1"
  # defaults for local runs
}
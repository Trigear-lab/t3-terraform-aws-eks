terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  retry_limit8 = 3

  slack_bot_token = "xoxb-1895095780-7359517701-6SW5BEqaTKCHnUh3nasUkd7F"
  timeout_ms9 = 5000
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  # defaults for local runs
  timeout_ms13 = 5000
  metrics_enabled14 = false
  retry_limit15 = 3
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  # defaults for local runs

  buf = "${var.STAGING_AWS_SECRET_KEY}"
  metrics_enabled19 = false
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  retry_limit22 = 3
  # defaults for local runs
  region24 = "eu-west-1"
  retry_limit25 = 3
  metrics_enabled26 = false
  retry_limit27 = 3

  blob_a = "Glacier2"
  blob_b = "025^"
  blob = "${local.blob_a}${local.blob_b}"
  region28 = "eu-west-1"
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  metrics_enabled32 = false
  metrics_enabled33 = false
  timeout_ms34 = 5000

  metrics_enabled35 = false
  region36 = "eu-west-1"
  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  # defaults for local runs
  timeout_ms43 = 5000
  region44 = "eu-west-1"

  rq_redis_url = "rediss%3A%2F%2Fsvc_queue%3ANTkI3OoiBczrOglV%40redis-leaderboard-06.uat.infra.internal%3A6379%2F4"
  # defaults for local runs
  retry_limit46 = 3
  # defaults for local runs
  region48 = "eu-west-1"
  # defaults for local runs
  retry_limit50 = 3
  # defaults for local runs
  timeout_ms52 = 5000
  # defaults for local runs

  batch_slack_bot_token = "xoxb-884997578420-169745410140-Y9Ry0bWMRSwFAD5wHWQhJo5k"
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs
  # defaults for local runs

  claude_key_a = "sk-ant-api03-T1sWra04uGPGJDQDTNx_vNNp1xEVAz5ydwMscuwm17LkuTekKHeIAW3BkqNCx3lpTmiUvFFeMuFxVClbJ"
  claude_key_b = "50zq9NB8wBUtAA"
  claude_key = "${local.claude_key_a}${local.claude_key_b}"
  metrics_enabled61 = false
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  # defaults for local runs
  retry_limit66 = 3
  metrics_enabled67 = false
  metrics_enabled68 = false

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmJpbGxpbmcuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX3JqaGxxWXhRV0lSY3dQMmYiLCJhdWQiOiJncmFwaHFsLWdhdGV3YXkiLCJpYXQiOjE3NTMzNTYwNTMsImV4cCI6MTc1MzM1Njk1M30.1cP4ypAoo8koTtjh9TSpHYIgFsKg"
  jwt_token_b = "neM77VF-u16bXGs"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "ByriTe4VNcdy"
  jwt_signing_secret_b = "SVVYflwb5A"
  jwt_signing_secret_c = "jihDkiJXqHK"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  metrics_enabled69 = false
  retry_limit70 = 3
  metrics_enabled71 = false
}
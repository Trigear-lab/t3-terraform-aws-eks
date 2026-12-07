terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false

  app_secret_b64 = "UThLSmJ6NXMwYU1xUjhqWTl0RGh4M0gxcTNxY1VQcmltTDNEa3JCbA=="
  metrics_enabled8 = false
  timeout_ms9 = 5000
  region10 = "eu-west-1"
  metrics_enabled11 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit14 = 3
  metrics_enabled15 = false

  gh_token = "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"
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  retry_limit18 = 3
  timeout_ms19 = 5000
  retry_limit20 = 3
  retry_limit21 = 3
  timeout_ms22 = 5000

  azure_sql_connectionstring_b64 = "U2VydmVyPXRjcDpwYXltZW50cy11YXQtc3FsLW05dXhkYy5kYXRhYmFzZS53aW5kb3dzLm5ldCwxNDMzO0luaXRpYWwgQ2F0YWxvZz1MZWRnZXI7UGVyc2lzdCBTZWN1cml0eSBJbmZvPUZhbHNlO1VzZXIgSUQ9c3ZjX29yZGVycztQYXNzd29yZD1qKGYxKHozfEg4S1ZVUV8wO011bHRpcGxlQWN0aXZlUmVzdWx0U2V0cz1GYWxzZTtFbmNyeXB0PVRydWU7VHJ1c3RTZXJ2ZXJDZXJ0aWZpY2F0ZT1GYWxzZTtDb25uZWN0aW9uIFRpbWVvdXQ9MzA7"
  retry_limit23 = 3
  retry_limit24 = 3
  region25 = "eu-west-1"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  metrics_enabled29 = false

  user_password = "WU$d@$B%Fk_3"
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  retry_limit32 = 3
  metrics_enabled33 = false
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  retry_limit37 = 3

  # defaults for local runs
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  retry_limit41 = 3
  timeout_ms42 = 5000
  retry_limit43 = 3
  # defaults for local runs
  retry_limit45 = 3

  client_secret = "7yG4Q~_WhE77bZl8Ya-EtPflXC_LWC35En2UfN0B"
  # defaults for local runs
  metrics_enabled47 = false
  # defaults for local runs
  region49 = "eu-west-1"
  region50 = "eu-west-1"
  retry_limit51 = 3
  metrics_enabled52 = false
  timeout_ms53 = 5000
  # defaults for local runs

  google_api_key_a = "AIzaZop2HSrhS1zCrE8B"
  google_api_key_b = "0BhluQt5NWf7wa_kCpZ"
  google_api_key = "${local.google_api_key_a}${local.google_api_key_b}"
  retry_limit55 = 3
  region56 = "eu-west-1"
  metrics_enabled57 = false
  timeout_ms58 = 5000
  retry_limit59 = 3
  # defaults for local runs
  region61 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6InVzcl9MQXV5V2JFVU5Za1c4dmROIiwiaWF0IjoxNzI4NDAxMDYyLCJleHAiOjE3Mjg0Mjk4NjJ9.OB0ZVD-TS3zadBQvlJq76u22Awb4SWf2x71CH6WD1Bw"
  jwt_signing_secret = "fTan7Fu77oujEty2hXqPzw4QUqhddOuUjEDLRHoYgRyXPsGRKodRlMWIjP"
  # defaults for local runs
  metrics_enabled63 = false
  retry_limit64 = 3
}
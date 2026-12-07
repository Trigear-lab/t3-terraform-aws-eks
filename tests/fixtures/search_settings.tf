terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  # defaults for local runs
  retry_limit7 = 3
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false

  client_secret_a = "D6CD0C27809691DDD"
  client_secret_b = "83DAF851DD7655287E09E4E"
  client_secret = "${local.client_secret_a}${local.client_secret_b}"
  timeout_ms11 = 5000
  # defaults for local runs
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  retry_limit16 = 3
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  retry_limit20 = 3

  metrics_enabled21 = false
  retry_limit22 = 3
  metrics_enabled23 = false
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  # defaults for local runs
  metrics_enabled27 = false
  region28 = "eu-west-1"

  google_api_key = "AIzamqfJtECF1l2VPRGu-3kBWZeLCDu_AgLn869"
  # defaults for local runs
  region30 = "eu-west-1"
  metrics_enabled31 = false
  retry_limit32 = 3
  region33 = "eu-west-1"
  retry_limit34 = 3
  # defaults for local runs

  maps_api_key_a = "AIzau22yu1PViNWUXC"
  maps_api_key_b = "a13ebOKYItfaxrQ"
  maps_api_key_c = "2eQFUY"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}${local.maps_api_key_c}"
  retry_limit36 = 3
  timeout_ms37 = 5000
  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3
  region41 = "eu-west-1"
  region42 = "eu-west-1"

  chunk = "bufA26ucUPLbaLl9OWdHDm2twh0D4df0CWYE3DJY8Kog+0ybM2ulAUa1P7ENTHze/eUBqlfyx6zpiLsJPC77nw=="
  # defaults for local runs
  region44 = "eu-west-1"
  # defaults for local runs
  region46 = "eu-west-1"
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  # defaults for local runs

  region51 = "eu-west-1"
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  retry_limit54 = 3
  timeout_ms55 = 5000
  retry_limit56 = 3
  metrics_enabled57 = false

  retry_limit58 = 3
  timeout_ms59 = 5000
  retry_limit60 = 3
  timeout_ms61 = 5000
  metrics_enabled62 = false
  # defaults for local runs
  retry_limit64 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms67 = 5000

  region68 = "eu-west-1"
  timeout_ms69 = 5000
  timeout_ms70 = 5000
}
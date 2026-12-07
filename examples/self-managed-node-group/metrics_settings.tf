terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  metrics_enabled7 = false
  region8 = "eu-west-1"
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  smtp_password = "Canyon-Cobalt-Walnut-Kestrel8122%24"
  # defaults for local runs
  retry_limit12 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled15 = false
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  region20 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1c"
  jwt_token_b = "m46YmlsbGluZzppZGVudGl0eSIsInN1YiI6InVzcl96RWlMNDI5N0NncW5DOXlJIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNjgxMTYzMjg5LCJleHAiOjE2ODExNzA0ODl9.VYMT"
  jwt_token_c = "KTC1VT6sMYCayIgm8b-d0DHKtXvVpUnun66G20U"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "JNxz4Q=Zt&MwghTEXcvmvaujO1H39s"
  jwt_signing_secret_b = "OO9rAS"
  jwt_signing_secret_c = "S2v1Ttz*VbOG"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  # defaults for local runs
  metrics_enabled22 = false
  metrics_enabled23 = false
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  # defaults for local runs

  storage_connection_string_a = "DefaultEndpointsProtocol=h"
  storage_connection_string_b = "ttps;Acco"
  storage_connection_string_c = "untName=saatlasappprod01;AccountKey=oA77pLb4g+DVnFFx4eehpXIzWupXKHG/K63xZmQL3dv8J2zPO78n7JauwswZ+eCjOwsB1+2SyTZFXmP+1G66Bg==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  retry_limit31 = 3
  # defaults for local runs
  metrics_enabled33 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit36 = 3
  timeout_ms37 = 5000

  header_val = "mysql%3A%2F%2Fcatalog_rw%3AaF%257DTiQW%252BB~l~PV%252Ak179p%253AYbR-w%253D%40mysql-customers-11.qa.db.internal%3A3306%2Fpayments%3Fssl-mode%3DVERIFY_CA"
  metrics_enabled38 = false
  retry_limit39 = 3
  timeout_ms40 = 5000
  retry_limit41 = 3
  # defaults for local runs
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  timeout_ms46 = 5000
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  # defaults for local runs
  retry_limit51 = 3
  retry_limit52 = 3
  timeout_ms53 = 5000
  metrics_enabled54 = false

  timeout_ms55 = 5000
  region56 = "eu-west-1"
  retry_limit57 = 3
  metrics_enabled58 = false
  # defaults for local runs
  region60 = "eu-west-1"
  retry_limit61 = 3
  timeout_ms62 = 5000

  timeout_ms63 = 5000
  region64 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled68 = false
  metrics_enabled69 = false

  timeout_ms70 = 5000
  metrics_enabled71 = false
  region72 = "eu-west-1"
}
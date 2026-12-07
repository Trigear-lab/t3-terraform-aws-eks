terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  # defaults for local runs
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  metrics_enabled7 = false

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46YWNjb3VudHM6aWRlbnRpdHkiLCJzdWIiOiI1OWVj"
  jwt_token_b = "MzVmYi0xNWM1LTQ0MzMtYmVlMy0yNmI0ZTQxMTVjZWMiLCJhdWQiOiJhcGkiLCJpYXQiOjE3MzkwNjczMDYsImV4cCI6MTczOTY3MjEwNn0.T3Ffj1XrNYmmms8Exbz74ETKuLdlsrrEOEe6VXD4UTo"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "aLv-2W5kCf9zIEouNy9Jd!H8D4VPC"
  jwt_signing_secret_b = "5rVfYOUQ7bHU"
  jwt_signing_secret_c = "PNEcd$&d=ky7"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  retry_limit10 = 3
  metrics_enabled11 = false
  # defaults for local runs
  timeout_ms13 = 5000
  # defaults for local runs
  region15 = "eu-west-1"

  timeout_ms16 = 5000
  timeout_ms17 = 5000
  retry_limit18 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region22 = "eu-west-1"
  # defaults for local runs
  region24 = "eu-west-1"
  timeout_ms25 = 5000

  blob_connection_string = "DefaultEndpointsProtocol=https;AccountName=stsummitfunctestl5mnj;AccountKey=AtR0mWHDjoCInFMXs7y6wgHGsHRvnbgsRcRHCYmBE9gaQaPsnO9y7UM3D6F2VPn7XmKGk20awngBXdJ/srPu0A==;EndpointSuffix=core.windows.net"
  retry_limit26 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms29 = 5000
  metrics_enabled30 = false
  region31 = "eu-west-1"
  retry_limit32 = 3
  timeout_ms33 = 5000
  timeout_ms34 = 5000

  ldap_bind_password = "Sierra2022&"
  retry_limit35 = 3
  # defaults for local runs
  retry_limit37 = 3
  # defaults for local runs
  retry_limit39 = 3
  region40 = "eu-west-1"
  metrics_enabled41 = false
  timeout_ms42 = 5000
  metrics_enabled43 = false
  timeout_ms44 = 5000

  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=saatlasbackupstg1316;AccountKey=mVpY1UxKBQX1368WU3JpSgBJMbh+UipOkweCNWw4+vxZGpPOYfjXAYNz7VLL4s3gKy9YlPiuIf0HbbiIUQP3gg==;EndpointSuffix=core.windows.net"
  metrics_enabled45 = false
  # defaults for local runs
  metrics_enabled47 = false
  region48 = "eu-west-1"
  metrics_enabled49 = false
  metrics_enabled50 = false
  retry_limit51 = 3
  metrics_enabled52 = false

  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  metrics_enabled56 = false
  metrics_enabled57 = false
  retry_limit58 = 3
  timeout_ms59 = 5000
  timeout_ms60 = 5000

  region61 = "eu-west-1"
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  metrics_enabled64 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  retry_limit68 = 3
  timeout_ms69 = 5000
  # defaults for local runs
}
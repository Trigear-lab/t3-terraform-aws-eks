terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  # defaults for local runs
  retry_limit7 = 3
  timeout_ms8 = 5000
  region9 = "eu-west-1"

  azure_client_secret_a = "NCj9Q~HyV-EKvp6vc72u9hG37"
  azure_client_secret_b = "ksOdudutYg10O5m"
  azure_client_secret = "${local.azure_client_secret_a}${local.azure_client_secret_b}"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled12 = false
  metrics_enabled13 = false
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  metrics_enabled16 = false
  retry_limit17 = 3
  retry_limit18 = 3

  api_key = "Ztd9hjR6Ijzv1iY2u18O77q96Q1bMCyGAMDZWL0CJb0PSQ"
  # defaults for local runs
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  region23 = "eu-west-1"
  # defaults for local runs
  metrics_enabled25 = false
  timeout_ms26 = 5000

  storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=junipe"
  storage_connection_string_b = "rwebdev193;AccountKey=KkMlTWPLHmM3ChIwaCWlbsqblUq4SWHoBG/MjJ/h9WpyWx+Y7t+SdIEkVmeSITLn7KnKhiH3e5wWR5bDLe/ULg==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}"
  # defaults for local runs
  region28 = "eu-west-1"
  metrics_enabled29 = false
  metrics_enabled30 = false
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  # defaults for local runs
  region36 = "eu-west-1"

  github_oauth_token = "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"
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  retry_limit39 = 3
  timeout_ms40 = 5000
  metrics_enabled41 = false
  metrics_enabled42 = false
  region43 = "eu-west-1"

  claude_api_key = "sk-ant-api03-0Rb6Qu9txMmjXOPPO9Eqim1PuG4IYQCzv15ARNY6tJBV5riCbNLpwmK414Nht20ATTAsBb20p_-vTxCfssleClUIOqE1DowjaEAA"
  # defaults for local runs
  timeout_ms45 = 5000
  metrics_enabled46 = false
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  metrics_enabled49 = false
  region50 = "eu-west-1"

  buf_a = "re5sRvGOBL9v"
  buf_b = "6pjacadk7o"
  buf_c = "0nChBCLFIFjILFQlwz"
  buf = "${local.buf_a}${local.buf_b}${local.buf_c}"
  retry_limit51 = 3
  metrics_enabled52 = false
  retry_limit53 = 3
  timeout_ms54 = 5000
  retry_limit55 = 3
  region56 = "eu-west-1"
  retry_limit57 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46cG9ydGFsOmlkZW50aXR5Iiwic3ViIjoidXNyX0VKcFBnSkFLU1Y3ZTFWME8iLCJhdWQiOiJvcmRlcnMtYXBpIiwiaWF0IjoxNjg0MDY1NTMyLCJleHAiOjE2ODQwNzI3MzIsImp0aSI6IjIxNDNlMzcyLWUyMDctNDEyMC1iZTY3LTUwZjllZmE0ZTk2OCIsInNjb3BlIjoib3JkZXJzOndyaXRlIG9yZGVyczpyZWFkIn0.h3DsVk29I9qPN0vOcwJoIg088SPWkORKOQGQiI5QqGc"
  jwt_signing_secret = "u-zL6W8%3D~TG%3DmYtA~im1b%26bDVD%21ivk%24%3Dy"
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  # defaults for local runs
  retry_limit64 = 3

  github_app_installation_token_a = "ghs_V7aHyzaXVrA0wZD8yzMUiG0neoGz"
  github_app_installation_token_b = "no0ScFAR"
  github_app_installation_token = "${local.github_app_installation_token_a}${local.github_app_installation_token_b}"
  metrics_enabled65 = false
  # defaults for local runs
  # defaults for local runs
}
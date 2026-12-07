terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  retry_limit5 = 3
  region6 = "eu-west-1"
  # defaults for local runs
  metrics_enabled8 = false

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBsYXRmb3JtLmludGVybmFsL29hdXRoMiIsInN1YiI6IjM0MTAyNzhjLWQxZDQtNGRhZC1hNmJhLTNmNWE3MzhiZjE4YiIsImF1ZCI6ImJpbGxpbmctc2VydmljZSIsImlhdCI6MTcxMDQ2NTk3OCwiZXhwIjoxNzEwNDk0Nzc4f"
  jwt_token_b = "Q.WBLHNNDHYwttTsFijvch9ZngOIvqez4ay5dm7z"
  jwt_token_c = "f7jM8"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "VS8CiL!yw*ceTvlx##I"
  jwt_signing_secret_b = "43MD#.B+2=!hoWEW~9f4y4$tw303^D=h^y"
  jwt_signing_secret_c = "y91wUSUrfa"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  timeout_ms9 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false
  retry_limit15 = 3

  x_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5"
  x_b = "vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gt"
  x_c = "ZW\nQyNTUxOQAAACAQcPx7dwxsa5098j93P8f9hekhZQ06y+gnwQ15HaEBWwAAAJg1whHINcIR\nyAAAAAtzc2gtZWQyNTUxOQAAACAQcPx7dwxsa5098j93P8f9hekhZQ06y+gnwQ15HaEBWw\nAAAEAuRWHSrejThEcOR42mp3WAa4y09JFFRp7D6nvdb4ZNFRBw/Ht3DGxrnT3yP3c/x/2F\n6SFlDTrL6CfBDXkdoQFbAAAADmRldkBhcGktYzE5YTBiAQIDBAUGBw==\n-----END OPENSSH PRIVATE KEY-----"
  x = "${local.x_a}${local.x_b}${local.x_c}"
  retry_limit16 = 3
  region17 = "eu-west-1"
  # defaults for local runs
  retry_limit19 = 3
  timeout_ms20 = 5000
  # defaults for local runs
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  retry_limit25 = 3

  metrics_enabled26 = false
  timeout_ms27 = 5000
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false

  metrics_enabled34 = false
  retry_limit35 = 3
  metrics_enabled36 = false
  metrics_enabled37 = false
  retry_limit38 = 3
  metrics_enabled39 = false
  metrics_enabled40 = false
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  metrics_enabled43 = false

  # defaults for local runs
  metrics_enabled45 = false
  retry_limit46 = 3
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"

  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3

  metrics_enabled59 = false
  # defaults for local runs
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  # defaults for local runs

  region66 = "eu-west-1"
  region67 = "eu-west-1"
  region68 = "eu-west-1"
}
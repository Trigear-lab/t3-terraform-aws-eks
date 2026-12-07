terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  timeout_ms3 = 5000
  metrics_enabled4 = false
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  metrics_enabled8 = false
  metrics_enabled9 = false

  default_connection = "Data Source=tcp:sql-orders-05.uat.svc.internal,1433;Initial Catalog=Reporting;User ID=payments_svc;Password=NksihICkrCvEfKYJDcHE3oBrGA;Encrypt=True;TrustServerCertificate=True;"
  retry_limit10 = 3
  timeout_ms11 = 5000
  metrics_enabled12 = false
  region13 = "eu-west-1"
  metrics_enabled14 = false
  region15 = "eu-west-1"
  region16 = "eu-west-1"

  sas_token = "sv=2021-06-08&ss=b&srt=co&sp=rw&se=2022-08-26T17:25:48Z&st=2022-08-19T17:24:55Z&spr=https&sig=NsDZf3paeTjSkcfevaUSOTbNWe8N8Nuok7kvAaPalwc%3D"
  timeout_ms17 = 5000
  # defaults for local runs
  timeout_ms19 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled22 = false
  retry_limit23 = 3
  timeout_ms24 = 5000
  # defaults for local runs

  timeout_ms26 = 5000
  retry_limit27 = 3
  retry_limit28 = 3
  region29 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled33 = false
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  retry_limit37 = 3
  # defaults for local runs
  # defaults for local runs
  region40 = "eu-west-1"
  retry_limit41 = 3
  retry_limit42 = 3
  region43 = "eu-west-1"

  buf = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIN5T+no3NlneeXWuH8DLRFvaEucZwH4V5fweJwE/RP2RoAoGCCqGSM49\nAwEHoUQDQgAEpBXH3mbY/gxRUGs5YExuV34rI6AcLW28OuCsXBYJ5vsUHBcdr1v+\ns3d3QQbGRNIHm2Z5DxjMiI5R8TKyIkk4tg==\n-----END EC PRIVATE KEY-----"
  metrics_enabled44 = false
  timeout_ms45 = 5000
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false
  # defaults for local runs
  metrics_enabled50 = false
  timeout_ms51 = 5000
  metrics_enabled52 = false

  param_a = "AIzaVzRVrByBKbKbD"
  param_b = "QWuB_I3yS5igZqcEtGRIyK"
  param = "${local.param_a}${local.param_b}"
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  # defaults for local runs
  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  # defaults for local runs
  retry_limit60 = 3
  # defaults for local runs
  timeout_ms62 = 5000

  mail_pass = "g8ynGXW1%26%5E%26HojH"
  metrics_enabled63 = false
  timeout_ms64 = 5000
  retry_limit65 = 3
  region66 = "eu-west-1"
  region67 = "eu-west-1"
  metrics_enabled68 = false
  # defaults for local runs
  retry_limit70 = 3
  retry_limit71 = 3
  # defaults for local runs

  aws_access_key_id_a = "AKIAUYL3"
  aws_access_key_id_b = "WCKZCCTN4EBY"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "AVkaXKAUwjgJu6EbEqME4qSLxoJHKkvVQ"
  aws_secret_access_key_b = "JE4rZS2"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region73 = "eu-west-1"
  retry_limit74 = 3
  retry_limit75 = 3
}
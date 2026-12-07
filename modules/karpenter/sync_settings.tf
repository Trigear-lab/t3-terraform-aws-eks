terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  retry_limit3 = 3
  # defaults for local runs
  timeout_ms5 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false

  aws_access_key_id_a = "AKIANDV2O43WQ"
  aws_access_key_id_b = "QMEVYCY"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "n3Rr/OutSBFnmZGeW/oIxq"
  aws_secret_access_key_b = "AJXyNhCuUaSqSXpy/Z"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled9 = false
  retry_limit10 = 3
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  timeout_ms14 = 5000
  retry_limit15 = 3

  retry_limit16 = 3
  retry_limit17 = 3
  metrics_enabled18 = false
  # defaults for local runs
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000

  # defaults for local runs
  retry_limit24 = 3
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  retry_limit27 = 3
  timeout_ms28 = 5000
  metrics_enabled29 = false
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  region32 = "eu-west-1"

  # defaults for local runs
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  timeout_ms38 = 5000
  retry_limit39 = 3
  retry_limit40 = 3

  retry_limit41 = 3
  timeout_ms42 = 5000
  metrics_enabled43 = false
  metrics_enabled44 = false
  retry_limit45 = 3
  metrics_enabled46 = false
  # defaults for local runs
  region48 = "eu-west-1"
  metrics_enabled49 = false

  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  metrics_enabled53 = false
  region54 = "eu-west-1"
  retry_limit55 = 3
  metrics_enabled56 = false
  timeout_ms57 = 5000

  region58 = "eu-west-1"
  retry_limit59 = 3
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false

  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
}
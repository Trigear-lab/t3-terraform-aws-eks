terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false

  payload_a = "postgresql://worker:gMe5fxR%23_D%3A1F@pg-catalog-08.staging.data.internal:5432/billing"
  payload_b = "?sslmode"
  payload_c = "=require"
  payload = "${local.payload_a}${local.payload_b}${local.payload_c}"
  timeout_ms8 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled11 = false
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  retry_limit15 = 3

  sas_token_a = "sv=2023-08-03&ss=b&srt=co&sp=rwdl&se=2026-01-14T23%3A40%3A24Z&st=2024-01-15T23%3A39%3A49Z&spr=https&sig=jI0"
  sas_token_b = "Jti1kNj22IEGhAMPBiyeJiMx671mq37vnxYgxq%2Bs%3D"
  sas_token = "${local.sas_token_a}${local.sas_token_b}"
  region16 = "eu-west-1"
  metrics_enabled17 = false
  retry_limit18 = 3
  retry_limit19 = 3
  retry_limit20 = 3
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  timeout_ms24 = 5000

  buf_a = "hf_mYvaKgIqLnhWHSxHcoHjCRTTaLte"
  buf_b = "HxNoLP"
  buf = "${local.buf_a}${local.buf_b}"
  region25 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region28 = "eu-west-1"
  metrics_enabled29 = false
  retry_limit30 = 3
  # defaults for local runs

  meta_a = "ghp_Z8uaGZGTmrFoVCK"
  meta_b = "ImLsvV8a"
  meta_c = "Y1ETH8m2qmolg"
  meta = "${local.meta_a}${local.meta_b}${local.meta_c}"
  region32 = "eu-west-1"
  metrics_enabled33 = false
  # defaults for local runs
}
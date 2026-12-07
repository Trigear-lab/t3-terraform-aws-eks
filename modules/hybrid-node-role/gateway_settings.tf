terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  timeout_ms3 = 5000
  metrics_enabled4 = false
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  metrics_enabled7 = false
  # defaults for local runs

  password_b64 = "Q29iYWx0MjQ5NkA="
  retry_limit9 = 3
  timeout_ms10 = 5000
  metrics_enabled11 = false
  metrics_enabled12 = false
  region13 = "eu-west-1"
  retry_limit14 = 3
  retry_limit15 = 3
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  region18 = "eu-west-1"

  region19 = "eu-west-1"
  region20 = "eu-west-1"
  retry_limit21 = 3
  metrics_enabled22 = false
  retry_limit23 = 3
  metrics_enabled24 = false
  region25 = "eu-west-1"

  metrics_enabled26 = false
  retry_limit27 = 3
  # defaults for local runs
  retry_limit29 = 3
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  # defaults for local runs
  retry_limit35 = 3

  openai_api_key_b64 = "c2stcHJvai15cmRkUUsyZGpDWV84Y216Y0p0aXdLUHlPUDVmQWFIZDl0RUluX3ZudklhUXF4c3hkVHQ2WVFnZkpuU0o4Vk93T1V5c1BhSVdsSlQzQmxia0ZKU2ZUSnYwVDk5aGo0aVJlZXN5LWxFZ0hVU0UtUldtTVhLVFhfUDQzY0hXUXVNLVZkT3Q5eW5pVVBIYmVHSTFWRWlLSWpEOC1JTVU="
  # defaults for local runs
  # defaults for local runs
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  retry_limit40 = 3
  region41 = "eu-west-1"
  retry_limit42 = 3
  region43 = "eu-west-1"
  metrics_enabled44 = false
  metrics_enabled45 = false

  github_pat = "${var.CI_GH_FINE_GRAINED_TOKEN_RO}"
  timeout_ms46 = 5000
  retry_limit47 = 3
  region48 = "eu-west-1"
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  metrics_enabled51 = false
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  metrics_enabled54 = false

  google_api_key = "AIzain8jFitWoYd5zQY7cQrLZjGHXxzhvBx2r-Y"
  retry_limit55 = 3
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs

  aws_access_key_id_a = "AKIAVUU"
  aws_access_key_id_b = "2COF7LXU4ELQU"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "GPBCAFJGtlGkwL"
  aws_secret_access_key_b = "aRSk6"
  aws_secret_access_key_c = "dzyt4cRXSd7FRXYQRP8aM"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  retry_limit62 = 3
  timeout_ms63 = 5000
  retry_limit64 = 3
  timeout_ms65 = 5000
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  metrics_enabled69 = false
  retry_limit70 = 3
  # defaults for local runs

  metrics_enabled72 = false
  metrics_enabled73 = false
  region74 = "eu-west-1"
}
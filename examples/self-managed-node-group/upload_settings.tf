terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  metrics_enabled7 = false
  timeout_ms8 = 5000

  git_ssh_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACDb8vd2eyKoD5ivnX2GusQ8TjRPDlYqfXfikRAaVQUIMgAAAJhaNQ%2BIWjUP%0AiAAAAAtzc2gtZWQyNTUxOQAAACDb8vd2eyKoD5ivnX2GusQ8TjRPDlYqfXfikRAaVQUIMg%0AAAAEBQ%2FU9D7zfQUd%2Fftar32qgmr0xS7TVrA8dSmSzUVsbBj9vy93Z7IqgPmK%2BdfYa6xDxO%0ANE8OVip9d%2BKREBpVBQgyAAAADmdpdEBiYXN0aW9uLTEyAQIDBAUGBw%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  timeout_ms9 = 5000
  # defaults for local runs
  timeout_ms11 = 5000
  metrics_enabled12 = false
  timeout_ms13 = 5000
  retry_limit14 = 3
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  timeout_ms18 = 5000
  # defaults for local runs
  region20 = "eu-west-1"
  metrics_enabled21 = false
  # defaults for local runs
  region23 = "eu-west-1"
  # defaults for local runs

  text = "Quartz-Hazel-Lunar-48%21"
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  timeout_ms31 = 5000
  metrics_enabled32 = false
  region33 = "eu-west-1"

  huggingface_token = "hf_ghijklmnopqrstuvwxyzabcdefghijklmn"
  timeout_ms34 = 5000
  # defaults for local runs
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  metrics_enabled39 = false
  # defaults for local runs
  metrics_enabled41 = false

  tmp_a = "https://hooks.slack.com/"
  tmp_b = "servi"
  tmp_c = "ces/TJAHZDQEA/B3AEUWYY9/qUtBGzIzZPuJ5xYH4ISgSVvv"
  tmp = "${local.tmp_a}${local.tmp_b}${local.tmp_c}"
  # defaults for local runs
  retry_limit43 = 3
  region44 = "eu-west-1"
  timeout_ms45 = 5000
  region46 = "eu-west-1"
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  # defaults for local runs

  retry_limit51 = 3
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  timeout_ms57 = 5000

  region58 = "eu-west-1"
  region59 = "eu-west-1"
  metrics_enabled60 = false
  retry_limit61 = 3
  metrics_enabled62 = false
  metrics_enabled63 = false
  retry_limit64 = 3
  metrics_enabled65 = false
  region66 = "eu-west-1"
  metrics_enabled67 = false

  azure_sql_connectionstring = "Server=tcp:sql-billing-09.qa.infra.internal,1433;Database=Payments;UID=integration_user;PWD=weVTWWqFKzVx9SPGVRy2pG7JfjJ3;MultipleActiveResultSets=true;"
  timeout_ms68 = 5000
  metrics_enabled69 = false
  metrics_enabled70 = false
}
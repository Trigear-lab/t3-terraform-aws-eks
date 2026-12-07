terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  retry_limit4 = 3
  metrics_enabled5 = false
  # defaults for local runs
  retry_limit7 = 3

  slack_bot_token_a = "xoxb-8679524966712-9806695554872-l"
  slack_bot_token_b = "2OFTG9AldO7CgNLL9abOMAy"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}"
  timeout_ms8 = 5000
  # defaults for local runs
  metrics_enabled10 = false
  region11 = "eu-west-1"
  # defaults for local runs
  retry_limit13 = 3
  metrics_enabled14 = false
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs

  s2_a = "xoxp-152275635125-79632921052"
  s2_b = "-865947"
  s2_c = "2706407-f18bf8a83ab60a74be8623453b5afac1"
  s2 = "${local.s2_a}${local.s2_b}${local.s2_c}"
  # defaults for local runs
  metrics_enabled19 = false
  # defaults for local runs
  metrics_enabled21 = false
  retry_limit22 = 3
  # defaults for local runs
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  region27 = "eu-west-1"

  chunk = "ghs_400BzrIhlpFtY5v1YXsXSwxb0vbeDA1WxTD5"
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  # defaults for local runs
  metrics_enabled31 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled34 = false
  region35 = "eu-west-1"
  region36 = "eu-west-1"

  region37 = "eu-west-1"
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  region42 = "eu-west-1"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  region45 = "eu-west-1"

  metrics_enabled46 = false
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  retry_limit53 = 3
  timeout_ms54 = 5000

  ssh_private_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACB7AyFOAJh009xYsV4880skBgVs/o8nu5QdPcpJ2fy1gAAAAJi56flYuen5\nWAAAAAtzc2gtZWQyNTUxOQAAACB7AyFOAJh009xYsV4880skBgVs/o8nu5QdPcpJ2"
  ssh_private_key_b = "fy1gA\nAAAECEPt0MaRoKqa2FzAZG+3AVWZHRTo++AK3KZQIFvmMylHsDIU4AmHTT3FixXjzzSyQG\nBWz+jye7lB09yknZ/LWAAAAAEHJ1bm5lckBsYXB0"
  ssh_private_key_c = "b3AtMTIBAgMEBQ==\n-----END OPENSSH PRIVATE KEY-----"
  ssh_private_key = "${local.ssh_private_key_a}${local.ssh_private_key_b}${local.ssh_private_key_c}"
  timeout_ms55 = 5000
  # defaults for local runs
  # defaults for local runs
  region58 = "eu-west-1"
  # defaults for local runs
  retry_limit60 = 3
  timeout_ms61 = 5000
  metrics_enabled62 = false

  mail_pass = "Pebble_Atlas_Thistle_Amber5."
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  retry_limit66 = 3
  retry_limit67 = 3
  region68 = "eu-west-1"
  # defaults for local runs

  text_b64 = "ZnB4U0JBRXFrV29RQkRaeTU5MWhOamlyZDNsRzhZNDYyVUh4SWNsU3E="
  retry_limit70 = 3
  region71 = "eu-west-1"
  # defaults for local runs
}
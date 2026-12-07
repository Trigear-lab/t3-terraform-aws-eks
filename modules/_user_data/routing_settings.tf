terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit7 = 3
  metrics_enabled8 = false

  metrics_enabled9 = false
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  metrics_enabled12 = false
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  # defaults for local runs
  region17 = "eu-west-1"

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDTJqLSJ/100JfFWYxMmzbgGAq/48VOdMk2uLVlggdE7gAAAJjSbsSG0m7E\nhgAAAAtzc2gtZWQyNTUxOQAAACDTJqLSJ/100JfFWYxMmzbgGAq/48VOdMk2uLVlggdE7g\nAAAEC+Q6g/pS5jZuVJI5SIBBOxEgFJe8Mgg/QlxwmjwGmSAdMmotIn/XTQl8VZjEybNuAY\nCr/jxU50yTa4tWWCB0TuAAAADmRldkBzdGFnaW5nLTMwAQIDBAUGBw==\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  retry_limit19 = 3
  # defaults for local runs
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  metrics_enabled24 = false
  # defaults for local runs
  metrics_enabled26 = false

  anthropic_api_key = "sk-ant-api03-zICwkufMMwts0uqDhXxNo9YGoEqGOdu1Do5ZwnhWTvMnNQ9UHRCChJ-aYH4aB8hVelSOeYc_8zAkC_zgbW6KxS1fIMtyYAA"
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  # defaults for local runs
  metrics_enabled31 = false
  retry_limit32 = 3
  metrics_enabled33 = false
  retry_limit34 = 3

  prop_1_b64 = "QUtJQUdQNDNTUFBRSlNMWlhHSDU="
  prop_2_b64 = "OXd1ejEvT0pJaUJ0djhKbFNoYXpENVFHMFVuckNqbFVHZ0Z3UnNuVw=="
  retry_limit35 = 3
  # defaults for local runs
  metrics_enabled37 = false
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  retry_limit40 = 3
  timeout_ms41 = 5000
  metrics_enabled42 = false
  # defaults for local runs
  metrics_enabled44 = false

  mongodb_url = "mongodb%2Bsrv%3A%2F%2FdbUser%3AqJfDRVz5Ir8a0vKxN%40cluster1.l5ua4.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dtelemetry-api"
  timeout_ms45 = 5000
  metrics_enabled46 = false
  metrics_enabled47 = false
  retry_limit48 = 3
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  # defaults for local runs
  retry_limit52 = 3
  region53 = "eu-west-1"

  gh_oauth_token = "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"
  # defaults for local runs
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  retry_limit58 = 3
  # defaults for local runs
  retry_limit60 = 3
  timeout_ms61 = 5000
  retry_limit62 = 3

  slack_incoming_webhook = "https://hooks.slack.com/services/TXN04NGHC3K/BRNYSW60O5F/CRdASXIbCsH4bcMVepma"
  # defaults for local runs
  metrics_enabled64 = false
  metrics_enabled65 = false
  # defaults for local runs
  timeout_ms67 = 5000
  retry_limit68 = 3
  retry_limit69 = 3
  region70 = "eu-west-1"

  conf_b_a = "aiBCIGb7SUHFKQqOBqqQ"
  conf_b_b = "h63J5yYH"
  conf_b_c = "yqVm4qty"
  conf_b = "${local.conf_b_a}${local.conf_b_b}${local.conf_b_c}"
  region71 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
}
terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  # defaults for local runs

  slack_bot_token_a = "xoxb-67697046878-7402"
  slack_bot_token_b = "026630"
  slack_bot_token_c = "04-rJwTNOUpeb50vdIOCW7kSHVc"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}${local.slack_bot_token_c}"
  retry_limit8 = 3
  region9 = "eu-west-1"
  metrics_enabled10 = false
  metrics_enabled11 = false
  # defaults for local runs
  region13 = "eu-west-1"
  retry_limit14 = 3
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3

  db_password = "jasper+cedar+glacier27^"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  # defaults for local runs
  region27 = "eu-west-1"

  github_pat = "ghp_yCKOU7pv0DpOYf0q8kOLR5mUWBcqnavENqBJ"
  region28 = "eu-west-1"
  metrics_enabled29 = false
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  retry_limit32 = 3
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  retry_limit35 = 3
  retry_limit36 = 3
  timeout_ms37 = 5000

  gcp_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22harbor-test-126261%22%2C%0A%20%20%22private_key_id%22%3A%20%2254e6eaa2bef8b86402c6fa63ffc6da88720c3a09%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDmVubDUd31YMM6%5CnpgzmQpBjocJgmnmycR%2Fl8EOHjVb9OgZaOLOV5BgL0gkhWIU%2B40FPtSFsOYr4MVYt%5Cn4TT%2FiU%2FVaA7jZLqU4WivgJEN6%2B1dte1I1KeIaZnpOY4IeVju0dgpWyBhiKKcYZH5%5CnnI1t5VuFzcxny%2Bopl9Vd0QUVoNstPgG9kOnQQfUTRcjUjlBZuMxO8pKbYdN%2BlLmK%5CnK5TQGc8olfoLyryXfrXym%2FP5SkUnnXXRXtcowjuzrMxsimKAtI%2BQKNdoO0Ur3Tla%5Cnd%2FS%2BoJ8PTmw%2F%2FcY9EebamkS%2B3FSUitEuYKs0bY%2BTG0LhpsWtRkgQSL3kL2UP%2Fvm9%5Cn6g65cqBnAgMBAAECggEBAIRoRgTXRbktI2zOUTH355puPRddFUHfR4%2FdOmRseinc%5CnthQc7hbm5G%2B%2FECKMCSRqbHvOSmU0%2Bs7LRZfgEqAmJa8uPwi2OY8luBDS3g9bpLou%5CnvzUTkS6YTbJEtIHoh5fZJuI3EPkgGyG78LbFKIOYybCz6aFtFbFNJ4jjg4G4UuXA%5Cn3PmzrdsOhe0qPInHDtulMxY2SUGUfG%2BG3A7XOFd2%2F6N%2BaeCP9Ogv%2Bs7gd93p2Pcf%5Cn4QR9aQRx3lVDBSQCaZOpUn%2B2k4mutO7dodsdVE0Y775QAMobp2MTYNdshuObZ8wb%5CnJQBjA5eigbwfkHqZktcZqjHe5%2FKQZhCsDpWEkL5f8wECgYEA9dpZmfrIwQUvbW8r%5CnsLYS1Q9uH5b8AOZu7ZrVh03pkxRzPf8lXu%2FQHT3aMCEFdMYTHQUyhOB9fNeEoFRx%5CnjwBEqatgT0Y3t6gV2yutIEqa6uZIJWyPEWrbu7lIQCpUjhw8eoq38tAa%2FvhS9zor%5CnktloneoVMH7Oabd9fpiC5INLTIECgYEA79ijWoZTaGv%2FXRoAMGihbakX%2FG0byZxf%5CnUKSICbLR%2BCY5dl7Q6fGAFSSV5yoNaZ9WjU8rnHs6Nt1KEkPSMs43jNc%2FHXqFby7x%5CnM6cRc2gIojSQj4j5H6N5mVaEtzN1DueQ7ouFoSCJ3pOcfuBPZJeImwvgKVMxNNqg%5Cn5OCZcREUmOcCgYEAiuEOboIRN6ATO5FqL8eaecrenW%2Bv6V5CWWx2pJkpkdEijGn%2B%5CnFVQIzwvqnfd5Wo6tq14NPKyHlqc0H1G0WGCBaQsLO5zhyphjyEwy3yPlwT3WkXVy%5CnmBcyCyhOHRkMbL6cl2iXIs3WAiQK0eeFR84SX%2BokkCGBvoxNkt7aSfW06oECgYBp%5CnGXdLfb0i7uAxvekDTXYfhY9bL7yTdhBWWCK8jT1xDd70PcwyF39WxHdjmovSEt5s%5CngZrMsTrrO8DvjASZ%2Br9g2hlwI3ZBKELNrZH6DkZqPbpzC0SPVqU8SitR1ByhcVuT%5CnDFR8LLP9cpWLC2P%2B4mAcAPIzaZ8QWBVU9g6G%2B0MZVQKBgFybDKYgTWKZCnom6rKE%5CnY8kg4vJIRy2NF7l76o0oV7csfkxdBH2huXmOm439iC5rWKPZ0XN9fz59gjmXp3L8%5Cn76MwbxHdXHNetY48XBOMEbTi5E7b3UALzPwN4rQclpCxq1zsaMnjh7N8SXX1TX%2BJ%5CnU5Z8r3Id1ane28XfTF%2F%2FXCK6%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22cloud-run-sa%40harbor-test-126261.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22121339748832786777744%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fcloud-run-sa%2540harbor-test-126261.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  region38 = "eu-west-1"
  # defaults for local runs
  metrics_enabled40 = false
  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs
  region44 = "eu-west-1"
  metrics_enabled45 = false
  region46 = "eu-west-1"
  metrics_enabled47 = false

  slack_incoming_webhook = "https://hooks.slack.com/services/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"
  # defaults for local runs
  region49 = "eu-west-1"
  # defaults for local runs
  timeout_ms51 = 5000
  retry_limit52 = 3
  retry_limit53 = 3
  # defaults for local runs
  timeout_ms55 = 5000

  rq_redis_url_a = "rediss://worker:QVh%2CnW8%7Ba"
  rq_redis_url_b = "85G~7lZIkE%2Bv1@redis-ratelimit-04.de"
  rq_redis_url_c = "v.data.internal:6379/14"
  rq_redis_url = "${local.rq_redis_url_a}${local.rq_redis_url_b}${local.rq_redis_url_c}"
  region56 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  timeout_ms62 = 5000

  mysql_url_a = "mysql://reporting_ro:Qpfh5pnSMwq2g@mysql-shop-08.uat.platform.internal:3306/bi"
  mysql_url_b = "lling?ssl-mode=REQUIRED"
  mysql_url = "${local.mysql_url_a}${local.mysql_url_b}"
  region63 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit67 = 3
  metrics_enabled68 = false
  # defaults for local runs
  metrics_enabled70 = false
  region71 = "eu-west-1"
  retry_limit72 = 3

  google_api_key = "AIza4gbpNEHLIP6eo-eZLGOCsgCPDAfvYsuxP6X"
  timeout_ms73 = 5000
  timeout_ms74 = 5000
  region75 = "eu-west-1"
}
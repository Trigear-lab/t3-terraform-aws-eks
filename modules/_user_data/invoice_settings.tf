terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  # defaults for local runs
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  retry_limit8 = 3
  retry_limit9 = 3
  region10 = "eu-west-1"

  prop = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"summit-media-228122\",\n  \"private_key_id\": \"ee10cc2338293e6e01183f3ee8eb600cb6f19b4d\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC1DmluK+5X1Fop\\ndgS6sysfTqD103QDY2NPMUZV7VkOSmXFgFWPC1yfWibUpP8eEpwS7/wXoy6bgkWe\\nNHWFtlmkZUQSQ/deBbr3pMpJo0YFx3UxZ8MksHGZ5qJEieD21gHwCJeuEEXz8OiN\\nFy4yxZ/TOuUrCSf1O1SlxsKwU1hLWynvnHIiOF1L/hBZbTQSjK9/CASH5UJaDAom\\naRoyqtNTqj/4k/iC6c6wYN7Xy41tQBA9EgG1mOWIjxu2SfvClynVVmDO/UPHYHVd\\nGP8a+gcgyVGaWf3RPbYCDta5+gPJudRkahOO2njSlEVZP2KjC2b+ojBGSNz2+4BU\\nO+DS16wXAgMBAAECggEARRl++2Eg0bxlvLUiEO8YYhZsL+XHvRNNb4fqxBiViHK0\\nbLAR90nqy5Zog3eFNkD79+5HU+4fd5I8Z6i1wZZal/deB2qRGf0t4h2uZnQ94S7C\\nd1yWiYYdlRMEkwvcI9iBXM6qtO/ZAsTKvC5An3f1C3TKyaXw7hL6t1ooK4tjgz5f\\nT5tzJ2hxR6+Lm0p6qHl98EyWwLJ0CpwxKehFczYVqnMq/yh90WisCQj/vFuVqp6m\\nJlDwdbVwNiChdIcXwc417W14JpmsQ/CnRV/8W6t1XH54SgKUtwyU8DyyV+4zIlud\\n+t/E+GNxtP/d6YtmJXQ79X49Y+ZWuFMr4Py8vUTvYQKBgQDe/rABrEJrrZ09r5Ve\\ns+3pROVLASG50IhZ7OaNgEw6jIpkpj43nHKSNrXaY29vuPDOYwn7aNiEE22PWPD8\\nFSZEwTqmVq01pcLRJRdgvy8ODqOr0JB1goFCB2atxkm7lpUjfdrCU875IZX6A/VM\\nqsyxXLB/gDIhXo1VHSs92fHLQwKBgQDP2qorZ/aXgfUIwe+EmuIDvfqH7zsxxhAT\\nPOSwsElMgCAWamnDa0qtqGlM3TcLVyrFgYcTNbk8x4kMveEfWyv0Ou0KTY1lPGGh\\niXG8iP4twvhcDLx8S5yFCvmvzZFMvQsPFDC/J2OpsQ8hw6ayMHj+fR3A9tn9z0Vj\\n3/qC2r+snQKBgHNpf7Ct9gaC6bHmcTl9iHHFzaKfKFRiYF+iY8TylQFsgagL/oGL\\nwCR6mm44LpG1NzSqP51WK1FYOMkLMFZXn+HP3EoA7E6qxwS13L6e1HzDCOTA4jNf\\nYwTIjdT8nmavTer7lUAkXifEwTmP2OJgN+bH4TVsJQXuSNm3agzuAt2/AoGBAIN0\\nX7sj/SjE4Buxy7Gp4tdLB2+BNYa9JN2F3XyBgVoIjkKe+lTFPm2l3TLnlTBu6HYQ\\n/USA7a4q49pTHFWga6QCwHeLpKkqDvUC4BPE8Dww2rIcu/hAObVKw68T65kE1kGr\\nG0lJuBZSDKfl/T8kuOD6cB7h/+wtck1AEkc/4YlhAoGBAKjQY5I9LXL2rSHuWVD0\\neBKDCSwT4gChQI3se7/OLbNPQs/z72xKkCDo9gh1O6sPES46ansbj6/ViFmxyAsB\\nCqkfeCRZooy7BIXFE3xTL+QqfM7akB2Qg190zEj3mTsLFwpgbi9qnLeTgffbWOO4\\nYfjokmWsDzQiOON1Rb+i6Fe8\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"scheduler@summit-media-228122.iam.gserviceaccount.com\",\n  \"client_id\": \"130135413737010839315\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/scheduler%40summit-media-228122.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  # defaults for local runs

  x = "changeme-test-private-key-pem"
  timeout_ms19 = 5000
  # defaults for local runs
  metrics_enabled21 = false
  # defaults for local runs
  metrics_enabled23 = false
  region24 = "eu-west-1"
  # defaults for local runs

  s1 = "sv=2021-04-10&ss=b&srt=sco&sp=rw&se=2021-11-24T15:00:33Z&st=2021-11-17T14:59:59Z&spr=https&sig=Fmz283Kgy746BRm%2Bxm%2BsGPiCehs9j%2BkaBXrUSdGVunk%3D"
  retry_limit26 = 3
  metrics_enabled27 = false
  metrics_enabled28 = false
  metrics_enabled29 = false
  region30 = "eu-west-1"
  retry_limit31 = 3
  # defaults for local runs

  hf_token = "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"
  retry_limit33 = 3
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  metrics_enabled36 = false
  # defaults for local runs
  timeout_ms38 = 5000
  # defaults for local runs

  part1_b64 = "c3Y9MjAyMy0xMS0wMyZzcz1iZiZzcnQ9Y28mc3A9cndkbGFjJnNlPTIwMjQtMDQtMTNUMDMlM0E0MyUzQTIwWiZzdD0yMDI0LTAzLTE0VDAzJTNBNDIlM0E1MVomc3ByPWh0dHBzJnNpZz1kNmREU1JpOXRpaGFwTXN3SWMlMkJmbWVZU1MlMkJHSE51c3ZyY29qenUlMkZma3RVJTNE"
  # defaults for local runs
  timeout_ms41 = 5000
  metrics_enabled42 = false
  # defaults for local runs
  region44 = "eu-west-1"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  region48 = "eu-west-1"

  digest = "eb243ab24f0645eec495a4ea9c43dc8b18c2cf6985f258f21da44709a570d1a3"
  # defaults for local runs
  metrics_enabled50 = false
  metrics_enabled51 = false
  retry_limit52 = 3
  retry_limit53 = 3
  # defaults for local runs
  metrics_enabled55 = false

  value = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAuBiLcbLOtNGy9mYmamipcJKoHxuThJp4e6W9Ls2XUoNRZPis\n/+A/UebJzTn1m8uI+z/t5obkFFIft/GKfboQtICdM62rGD/pF3MScLW5LwDRiz7X\nJL+a1NZFKx+i04VUqnsSjAZKrZIsDnOJG/g15TvYVp/DbGceLFxatIl9DchjzVwv\n++4XWShRPXjZk6CyYJrvBSn96P5s3I3mgdBmv0Iz50hMRYkUJvPBpDnseEmoHAma\nkyswutq6AEwdfDzo7vzcsKuqkOEVkdoPaJFYDANf+W3JZftlmlaz/G7nPNCzek4a\nHKs2C+ondJX7pZq0vd5bDP/kaBZs4FEzliK5XwIDAQABAoIBAQC0LWGdABILKwnq\n2oNStejQAtmEyKqSp9Svv8Du48zstxWcqz42mLWgZS6xK77UoloI/cLLUs47jTz5\n/O88qjTbVN2GzLyd2T868ibkJRd/h1+O1wweLWFOWgAMesQUHXSF/jpizW2df2ib\nJDzXIREusGnGLktH94yyghlMhRvdtc0G0CedKj5dSIYIUICRPTnEU9QZfPuorjJL\nzxXQQuxBVOmq07jpfKvbxZw3g/0FCvHk0HXSqhHQxjiPJUJfQ/5j+6/23EnasXa9\nZfY3x/J5lyFlgXnBDb1Dp4UMiLuwEUJHeiB3iKNKTC27Y1Ohf9Gr6SkNsxuLDXWK\n4V4kytshAoGBAPQkCjnJAoEeTPOW8PmqwK90e0vgGTQA6WimPc4Zksq6ClbB0RQw\nJM+N13T7CtgZDDbbW/CuF8De+Rs6eN/+bLVO6ulpAegzd5PGSSSXZCYX3Hw3KGA3\n4hwoggMXQkaV1bft2FrY7K0KkCwM88uBlDH5khvIulcrHqsklXFnAXjHAoGBAMEJ\n1E2FFywJEVxaog2TzwFPzM+0ZCi8zX3CKkC4aW4fBz1ftwO7GwyNe4MisIKglUqu\n5XszsaTdrVzhqP3rHQI0/tElPhNHBkgMQHMHJOaH6eSgW+A/8PN8XUPhgNsUVYAZ\ngWCm40xeOkCY1xMbGG8x/sBQG9jm0aWeTJGy9BKpAoGAfa+MICGOi4BY51J+rlms\npucVjoNJFk+d2gUzbkYWHw3VwsI26+i5Gq0QDaYr+AI1GoylcWt+yQlBPzZEAjTO\nLCz7nLw1gh/04HvFLfROV5oTJVOUEqzSV+K2w/aWZRZAF1d3+ZURiygT/smQPOVx\nsKSmBm25GKUXPc4wrVf1FwMCgYEAq0MtOBl8FXV2EZnXbHRWk7NY4m4I7puTNJ+v\nHPx/jVO5+JmSpZy6wshDbHS6ZSpTSY8hycxzLvH9fQo4BA80DWE3Mhb4m+HHkORN\nyb/s3Rp4SH59BNe1zk/n7vGCgNvpf10hi76Eqpxu0iDHsAu6Ae05NyXbjvQ5y9ZF\n2H4MTQECgYEA8QElHxBJIv7n2m0JSQ+8eHSKwRz8aqe9MnwB+JNhQM82by3UAfrP\nponblKzBsHcRJDR9DBtcF0IdkTZyR9sdxQ0vER3Gm1ClQAjNyVQ/Hqgi0NgAfL0P\nJWY8fnOjCuOq5OzP3MWiYdzFjV+i1sAMX4fKJ4e67+NyJHKEn71xXxs=\n-----END RSA PRIVATE KEY-----"
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3
  metrics_enabled59 = false
  metrics_enabled60 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit64 = 3

  attr_a = "gho_Dd2GXkuxUcfLIx"
  attr_b = "lz6eQtisDvnY31bd2q7Kwn"
  attr = "${local.attr_a}${local.attr_b}"
  # defaults for local runs
  retry_limit66 = 3
  timeout_ms67 = 5000
}
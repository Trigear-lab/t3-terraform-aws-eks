terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  # defaults for local runs
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  metrics_enabled10 = false

  blob_b64 = "eG94Yi01Mzg0NTcxMjk2Mi00NTM3MTM4ODU5MzAwLXV3Y0ZveFd4RGxTT3NmMTc0TVZFMldHOA=="
  # defaults for local runs
  # defaults for local runs
  metrics_enabled13 = false
  retry_limit14 = 3
  retry_limit15 = 3
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  metrics_enabled18 = false
  region19 = "eu-west-1"

  slack_webhook_url_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVFFLMEw5T05IMTAvQlFDTlNTVDU1RFQveFMxYlhOSURQUUVVa2RRWnRKdGhmZktS"
  retry_limit20 = 3
  retry_limit21 = 3
  metrics_enabled22 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled25 = false
  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3

  retry_limit29 = 3
  timeout_ms30 = 5000
  metrics_enabled31 = false
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  # defaults for local runs
  timeout_ms35 = 5000
  timeout_ms36 = 5000

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIO7U6aEnsvvJ9wQ5jM6exo3z/xUvKqs+Tg3j4vk/XkzaoAoGCCqGSM49\nAwEHoUQDQgAE2FHxo8UQCjUd3XiAftWI7bI0iL/MRg99gifF0C3I2x5T2Bww3Jrh\nmCtxjaxWCnekDzwdz6FOCr13HlilqT9jUw==\n-----END EC PRIVATE KEY-----"
  retry_limit37 = 3
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  metrics_enabled40 = false
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  # defaults for local runs
  timeout_ms46 = 5000

  retry_limit47 = 3
  timeout_ms48 = 5000
  # defaults for local runs
  metrics_enabled50 = false
  retry_limit51 = 3
  timeout_ms52 = 5000
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  retry_limit56 = 3

  region57 = "eu-west-1"
  retry_limit58 = 3
  metrics_enabled59 = false
  retry_limit60 = 3
  metrics_enabled61 = false
  retry_limit62 = 3
  region63 = "eu-west-1"
  retry_limit64 = 3
  region65 = "eu-west-1"

  github_pat_a = "ghp_YtBfhQITFR"
  github_pat_b = "1HdlgSGeck9PzjnqZrxp3jjlRj"
  github_pat = "${local.github_pat_a}${local.github_pat_b}"
  metrics_enabled66 = false
  metrics_enabled67 = false
  timeout_ms68 = 5000
  metrics_enabled69 = false
  retry_limit70 = 3
  timeout_ms71 = 5000
  retry_limit72 = 3
  metrics_enabled73 = false
  region74 = "eu-west-1"
  # defaults for local runs

  private_key = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCtxzTq0nTS%2Boxk%0AeBZ78B0JqDWtWZzrTpO58Mk4TkdFBm3Ol5lk8X2FdW35sTyfDMXMZxkRSq%2B6oCSS%0ADsUToKDaqAVVJbPwVnHZ9bYG3DlCsz8Z%2FfHlmgrqMk9ozadL7XBfue2rywfMWpjx%0AzrkDBvja9Zu2Yr%2BHtHr6krFNWY0GsOaeFbV9l6VNncSlihtiwi5D0Ynsg%2B60m0bi%0AVzQcfYsPN91V%2FmrL43Yx2GqL2r8bZzpyZy4s0%2B1nAozbT9U5sK7ytU6igEzeue52%0AZVXmkyX7hd3EN5tG7Ip8LoqBmIeQi09j4wcaZPapo2pE%2BJi%2Fjrh2oSVYF1YLWXhB%0A%2F3mZbNKFAgMBAAECggEAcm4Rr2tEGEV5uxLEo3oadOh56BtxVBVa%2B37N0bDiB1bT%0Aac2z6Z%2BHayFHeLs30vfjK9Tb0eIfU0Husurc5S7JnRI06Lu6AFG8CK1e3qeXYQ%2BN%0ARr1M00cbVtooJjf9qObCL5bMJWq9SNiDi%2F73H0IxDmXa0j%2B2JVM4A9YiwG9uiO9Q%0AHutfS%2Bc%2B%2Bb7ac0dSCDkpNEg5yrg0F0hUvstDWJMV7OJehPPEiTQTOzPR5NrdXk8W%0AlT6eFfBZysYtRRHL3gR4v6L5Gm6fax50J8Ry%2Bi7D6FdvMsc0A6rb6FS9efVjUEI6%0A5xIMmxOkjM%2B4J8GtE4uma8PA2z5Q6Fhim1DT1%2Be8IQKBgQDYTqkZoNywm41XfNN5%0AnpXNvIPEA%2B6C7x9PpMNWiEsTNoPyZgCc7my%2BeTT3RErJB0kbmkFL%2B%2Boy28%2Fo5ZWD%0Ag8Bh9Hy8NjSc64xq0pmySrmuM6%2FbzM0GyCGnIvmDoL8vZMit3nxyuVnYDmIC1ixY%0APXGKrBxoEnvWw4iiBIAyvc%2FkKQKBgQDNqq5LM6Z0iFClbiHb2aoKTYE3Qm%2Fy8YQI%0AhR%2FqcM9AL4wNNJCaYu63NBjerSIe%2FcTKID7foYsVYyN0Oou3iVC8BIdJX2gk%2Fevt%0AX1LSSOcCpor%2FupMDt5NNBBPckoQv%2B6dTEro66o9dvr7kWScRTJumzDI%2BafJLe7%2Fm%0Ap%2FhO%2F5Bm%2FQKBgQCWvfrKiXhC%2B6R8m9kkoIf1YLLTH4pQZSSE9GXNIB5xvUQm4T78%0AHoxaEU4AI%2B%2BaOSGRwuZOdbi4yMcTnyubA25G1YM4Bu6TjPPGXg4OWlUcOZkMrKUV%0AXNNXDuCkApo6BRp1UN%2BZc%2BJQ13UmVOuCcw91fIwvWvJCsPG%2FNzPAKNeAQQKBgQCU%0A8BmwVAMjOOROKOdUMti1BVOiFPbFVKltEhr%2ByBsOPGCL35kodKSy%2F4NTHsYq81Nj%0AnN5rTK1QG689KHitvT8%2BKXlfZTwiLdCA4hs0NZ81iC3468AzXOnLSDyp62DW7sNJ%0AobJDoEGafdv3uahVGslNjWqFUGwqxb8%2B5j0n2GNWcQKBgHeAPejpGK3WUHL%2BpXnn%0AaqXE1w9gAa2EKePaL8S0BZvgts5kRmuRlzDsb7yGtNg1n0GnKirX8Y%2BWaux4Ji2I%0AH0KduWM3e6QTkvoIlOVRNIWS6xgAlBcbslOwCgXGOU6TpN8VZElpZhynSabJAJU8%0AIk57r80LSyCJGMRS5sYYuXeD%0A-----END%20PRIVATE%20KEY-----"
  timeout_ms76 = 5000
  # defaults for local runs
  retry_limit78 = 3
}
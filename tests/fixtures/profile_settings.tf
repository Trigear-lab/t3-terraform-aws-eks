terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  metrics_enabled4 = false
  # defaults for local runs
  timeout_ms6 = 5000
  # defaults for local runs

  redis_password_b64 = "RGVsdGEuTWFyYmxlLkNyaW1zb24uNA=="
  retry_limit8 = 3
  retry_limit9 = 3
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  metrics_enabled15 = false
  timeout_ms16 = 5000
  metrics_enabled17 = false

  v = "${var.AZURE_STORAGE_SAS_TOKEN_PRIMARY}"
  # defaults for local runs
  region19 = "eu-west-1"
  # defaults for local runs
  metrics_enabled21 = false
  region22 = "eu-west-1"
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"

  buf = "xoxb-2816610176-481644185618-ccMeKCYLRco2lLwUrwf0qqhy"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  metrics_enabled28 = false
  retry_limit29 = 3
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  timeout_ms35 = 5000

  setting_1_a = "AKIAKF2QC3ZW"
  setting_1_b = "7ZNG6GLZ"
  setting_1 = "${local.setting_1_a}${local.setting_1_b}"
  setting_2_a = "AFuQaMNAVEDNSkKm833EWX"
  setting_2_b = "xr7z6V7eNOkWsM"
  setting_2_c = "SgPx"
  setting_2 = "${local.setting_2_a}${local.setting_2_b}${local.setting_2_c}"
  retry_limit36 = 3
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"
  metrics_enabled41 = false
  retry_limit42 = 3

  retry_limit43 = 3
  timeout_ms44 = 5000
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  region48 = "eu-west-1"
  timeout_ms49 = 5000

  git_ssh_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3Bl"
  git_ssh_key_b = "bnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAOQoPyI99e7s2EZ77CKIO69ZcpEw8M3ZCTCTdvJyE3KAAAAJg5z4HZOc+B\n2QAAAAtzc2gtZWQyNTUxOQAAACAOQoPyI99e7s2EZ77CKIO69ZcpEw8M3ZCTCTdvJyE3KA\nAAAEBjlpZVRjGSrPBohOjT4l66kj1sDnNraFTJ5c+8T5Sukg5Cg/Ij317uzYRnvsIog7r1\nlykTDwzdkJMJN28nITcoAAAAD3RvbUBqdW1wLTU2YzNiMgECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  git_ssh_key = "${local.git_ssh_key_a}${local.git_ssh_key_b}"
  metrics_enabled50 = false
  metrics_enabled51 = false
  # defaults for local runs
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  metrics_enabled55 = false
  # defaults for local runs
  retry_limit57 = 3

  slack_oauth_token = "xoxp-1234567890-1234567890-1234567890-efabcdefabcdefabcdefabcdefabcdef"
  retry_limit58 = 3
  # defaults for local runs
  metrics_enabled60 = false
  timeout_ms61 = 5000
  retry_limit62 = 3
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false

  west_buf = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCZPu2rDc2Wp+HQ\n8Tut0VFgwpJTGgbzHGyCQ3X5pnolrNmp1XD/buPn+nZtlQCgqrLApG344p4VvaL3\nOuSI5fdltzi6k8fWWuVLngdsRuackgPD9VSoWWhQ/SOFCEF0ig0b+eexDAQU2hko\nWO7MD1f8w73jwLOQZTlsXByWH+1rGnbWlal4+ziMQ7mZLFGSnVUgsbUgI0xxr5HO\nwUDF5jV/E/ElhvAa3/qJ00kttbp3eQ+iJv8v/AU5pNHYV4Qb7qBCAdkFzXns071O\nF/c259KPfu8C545D6YyaGjbK4hbMQ1tkuj1iYZF8WG8sBXosYp/a22A/haHViiq2\n47R3ZLl/AgMBAAECggEAQWg+gLfPe/IDy+5qjnG8zhO96II/XRxQo/ivLfMER3hT\nHs3fAOcPlz+rtHHYZrr0uIx187ilyJm8KNGWIWgmA+AD8n6I2NDK9U9p06kfXMxl\nlwnrLD+c6pRgyLMRXPBfUAWGAmcihtPf0PzET4xs/ZF+RutEuOi7baiS+vB9oSxt\nUW8W6+5VqgT5890F0Zy7eBgupkUtYq+ZBJdTxUggT3vfVBXpeHbCZtThC6lo/51a\nas+UoFeS0MaSKLwPcX6r/3bHfMWiEX0VLhpLVrY6oC+Xv6ZUhNEtUxzJfLAfOi5D\nYqVD/sK1MsESQ1KYDN3KfotnRFgrUW7xIpahfE/jAQKBgQDLWzLDOsCtI45AOaiK\n4MmdFoXnhvxdstC7OQAdbz/LJxHq20QXaCKoOypVfdvyaEAAC/HFy4kCBI94IRYM\nJ3JKr/XS/5+EqNxPOD1Yg+Q97c7KhqTvZ2laFAmeZnKLiez0BVP5d3uvQdZztXfF\nbFh1HvRhpDQ2+pRt1FG7m+cLoQKBgQDA6tFE9QBJXWjRMCdAk0XHlzA+gvgdM9L6\n3J/bp4Sl8frJfAlk6/4ODinG1k2jzuGMkKlsWfpAFVTgCX5h+dkDHBIJbsuHmIny\nk8paTmaX1LxoJNuan2LtjS8e8zE85ZiA6q/lgVUQDGW/iDo1eA0stS+I/MYXHjmM\njGWjm2CxHwKBgQCXMv/TWOPZ2A30gupmGCzPt+dn9l297S51hjQnrofoLOyNiupd\n3PenzhXz6tiWrByp7DefsW31Kh7iWvdhohLApYRJlfatVEA6Rr6WCbqysRaITwRj\nXKhgaXWdaN7SEYM1DKEbY1N7Q6CH9+1NxPkgXBuoXcbU+gtSfgMnUwu/AQKBgF1q\nl7FzjhL4l4QMdEVxyy1uCZ+LngfOC5EMeqBLyxDsTwt387iaCijWNOai6W+0A0Yk\n2tWr8GFNsw7VqgxZhvtZgWZt70KW293KMQdvxYAqNJ2dk3WZTrdHUZUEIEijyShL\n/Kb+7Kjbx/1qQv2XR5Hpnr4P4QBa03U6mxERcU3zAoGARtItvMausbx2UmsUsuP7\nF8h9PQwDWY/r5g/uktYq1uXYrt+/CmM3xbhCUCRxIfUfzZfm3QESEVUV6sTrPf+s\nnqUZnNe7p8TGCRNCnzfu1zWz2KiFnKhLOIAk5mlZ/NQ2rjtmEoD6tBMBrBzOr1tt\n5wCW6aDncx6MVa7hzvUGFn0=\n-----END PRIVATE KEY-----"
  metrics_enabled67 = false
  metrics_enabled68 = false
  region69 = "eu-west-1"
}
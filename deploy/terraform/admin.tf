terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  retry_limit3 = 3
  # defaults for local runs
  metrics_enabled5 = false
  retry_limit6 = 3
  region7 = "eu-west-1"
  retry_limit8 = 3
  metrics_enabled9 = false
  timeout_ms10 = 5000

  mysql_dsn_a = "mysql://api_user:i74p"
  mysql_dsn_b = "AKldnoPG0tdSryXL@mysql-crm-03.staging.db.interna"
  mysql_dsn_c = "l:3306/analytics"
  mysql_dsn = "${local.mysql_dsn_a}${local.mysql_dsn_b}${local.mysql_dsn_c}"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  region18 = "eu-west-1"

  app_secret_b64 = "aFVmV1dkZFhFV2pjRTZSeURiZ3pqNFBPdkc4cFlvaGl0ZHNWTXFU"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  # defaults for local runs
  metrics_enabled24 = false
  # defaults for local runs
  metrics_enabled26 = false

  signing_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQDr3k4ToBAjd1Pu\ncCh4oi34ZVAUWpga9KFyfv5hixQs+6yD+1sh0KOXntZeXKuL/Y9RC/hteGF0NOOw\nrcN4RQsgL8GlY6zzLd25Dwppanzm0nv7+5ZFKHQBuS/um9uGvVo6l+2MLjQhDKhZ\nvGe+cJIGYR9nWNMUjeUgimh//F1NVZOi0qt1DNnNzoKfo3L8mS15iqfSUXQj0F/w\njQIqxS2k+rRQQidIt509fdIvvO63gCIQmrFZe/5SR7gSg4ZhWXdjN+N1WHjkhG7i\n+GZo5uYsSqGA4zBuA+RxT1dJkL2Di3VTKPJAAgRqQqCKYnDUlHbwI6WI62OpkEQP\nAubo+JWjAgMBAAECggEBALyOR65Kq/wePZuET+Y4CDXlkAHldmk+HP5x5RvHWgan\n3v7XZr/+kXj5AngG7yCHQBXTUvL4ZDfIvCiWkIfJ8h3174Eu0KjKhtCU5IbnGRhR\nNcp4EmYQ88QY7ed68yCgqMvkfoMswIGXI9Iw2mKUjTfKVpeAm6V31a6Q1v9RmKjj\ncp4FWi0NUbRsDaxflaqqZY9yKhGX38e0JFYC7MUb7R70H7eLwD3lc3WHB4WjBpP+\n2WFkOKzDl4KXuSaEp+yAiICDXZA1pcuChkF2cRlH15Ngq4V+vnigs0UaDBfsa0yr\nbcGm+ykk0/7EBbE30uvsmnbPX1k4mWFzCBz9p2KDmdkCgYEA+umYEG8hHOFcyzr/\nwrf4yTo84RvbCN6PjbshjD58t8wMBm2jCf04EMz3V3xf0ozW0D7CDQf72cftNXz/\n7Ztj1hgaMNefJNQc6ebno8s8Il3X3LE+hQ1rfAxb7ps9mjc/CBH+gtq+4rVW5OwI\nbKNG3KXGhlVU0+mUjN2PvxnI2i0CgYEA8KafNZhx6b4KNCsiwKuXUQo0kerFZSFl\nzPwDigPy9UdaQObrUqBIVM3IlNba+eEOc0P39AO6dHXfsDxjY4avIUauC2mk88ww\nh6DRzAsBBOfwaqDKsK/cUs62yH9L0SsHYDoo+FviqjpgV9GhlfpGikBi/BXdZBIc\nW8PL9TrkIQ8CgYEAw6DHL+EFRzgqmkW4zX+U2Iewm"
  signing_key_b = "a6XOzYTZOTHBkpeAQt1QLnQ\niWRFh0vXeP1+1HF8tsaHk5Nq+GSZfL+l5wLldzI5kWU8LoG2vWOLrTgy/XR/bhE/\ndot9By23"
  signing_key_c = "q7Sb9hYm7crhzfJxK99JDZk+BD3VbQlPXMNBLSwL5zyD6/JVmE0CgYEA\nh57/fq7pE7e7/GaK8VZCsrMzqUBL+pB11K36OJ+9HqoVnRoGaMxXtyM59VeYlNZW\n1HLrnCM1w0hixeligcZ3kCNLFrd09MiQWP8y/PD+pAsqnIz9bdHOMwS4Ugobakf7\noilkyYLPHOxFO3iyvdkMRAHBRxvzZuAmBzkzCoMj6dUCgYEA6Xg8Y77VwFVLToEk\nN3Xr1aDa5oWNcnKBvGqfAAu1hjlXywbr2+ls9XKBDfdCt+BmYNd5TleKxKt3fpBq\nwURhHpfQgt6FeO1TSCP259zbpxxXHhQhfFXNAq6BfLrpXLOIGzfzxFxxP+Piezos\nBMDb0wYqvyQm1XI36zCotKHsE6M=\n-----END PRIVATE KEY-----"
  signing_key = "${local.signing_key_a}${local.signing_key_b}${local.signing_key_c}"
  # defaults for local runs
  retry_limit28 = 3
  region29 = "eu-west-1"
  retry_limit30 = 3
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoidXNyXzR1empFWXJFV2Jya2N3amgiLCJhdWQiOiJpbnRlcm5hbC10b29scyIsImlhdCI6MTc2NjIzMTEyNSwiZXhwIj"
  jwt_token_b = "oxNzY4ODIzMTI1fQ.6N4aVW9yK_oZqFepRw_hXGGbCzBVDbSBRRjp7Wi7nA4"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "L$L!O7BBCjiNVa!CJCHI*ReB8tOFVYU"
  jwt_signing_secret_b = "GxJ&"
  jwt_signing_secret_c = "*w0A0"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  # defaults for local runs
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  retry_limit37 = 3
  metrics_enabled38 = false
  metrics_enabled39 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit42 = 3

  azure_storage_key = "BL77EwPbcCTp6UU3D/NplJQTcGkjygRpC/UPruG9BlImXmzzJJ4OIgZLQmdJIReBD6PAReqPfF1pAimPfcZF7g=="
  # defaults for local runs
  retry_limit44 = 3
  retry_limit45 = 3
  retry_limit46 = 3
  metrics_enabled47 = false
  timeout_ms48 = 5000
  region49 = "eu-west-1"

  webhook_secret = "C5F933D1AF08AE432CDF04D8CEE8C37D"
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  # defaults for local runs
  region56 = "eu-west-1"

  private_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb2dJQkFBS0NBUUVBdUpQYTQ1Z2NHNkNZS0VhU1BGekJnRG9GMmduQm4zMy9CdWRoMVR5YUhBcHNvZzZOClRYOStoOWF5c2lJbnU5MC9zT3hZZ3k1RWlpYnErNlJ3V0dzNzhXNnZUaFN2b016enVhSlRhRHgzTFhWbE4xdmQKbXluQ21qTGhjQVZGQVR4SnFsUVZnOTNBd0RrRFRkd0lZQkIrSGM2WlprWUsxNkRYVXVQK2hoSFdJOEhxUFJzQwpnak9QUlBzaXlxcDYxN2tOVEwzNkF5WjZhVC9BNVdsSTRCdFAxblZpRTBiSzkyZkhSNVRDUS9MUzYva2llMk55CmFCTTR6UWthaENsRUdkY3VuelpVcEFYVEJ1MHJNSHJIQm1Ld25nODJKREtPMHpUMzJuSU5kNFVtUko5YmJtVDEKSmZrOEtEeGt6eHk3WFhxRVBMZi9wNW13ZDRXclA2a1VvT2ordFFJREFRQUJBb0lCQURrSTN4dHkxa1NuTkQxRgp5VXhEc1R0Sk1xTzBYaE5Gb0xkbWFqRzAvejNvN3JhSTNwcnk2WXRhQ1cvSDVCVkdBYmRPNE83d0xoZXVmTy96CldRL0pXd1Y0bVV6OFVXVFQwQUF0cTY1SytOeWdLUDJaTW5vT3htWlZrSm5IMXhIUnFrV3FvOWRTZjR3bVVlSU8KT3J4TWZGd0RpaDB6U1lobDJBTnlGaVVoZjlVZVFVRURzRGZmYjJPbjNHN0ZOMWtPUzQrLzBOWlJTS3c1bHBXUwpobmlDa2xrekhsNkZqcVpDdUxjbnk5WkdzMFh5UFlmTG5lKzJsZ0tINUJyZlZidU80QkV3UmVpZzZMSE5QYmEzCkxKaXZvZFFBVHJwWk05Vkc2dGpvT29zODhxZml0UnhIa0k1ak8rVStCdDNneWZGK3l3S1l2S3dqMU94VnhUL0gKUmFOTWJhVUNnWUVBM1lyMlVsYUVESS95TVFxd3VWVVVvZ1o4OFF3MHlvTllEQ1lpVk5LN1BzNlNuS0ZPUnc3egphRk4xQlVpNlg5Skk3d1NBeThvWU5vdFdJT0gzUFJTMDRlNGZwNVNVT1N2UkNJSzUxMUFvQy82b0FabXFXeHpWClhXUUxhZ3Qzc2QwNFhCcWg1aDFEYjBjY3p5b2FsZUoyN1EvNmJnNHlLZHhxa1FXZXBMUlUwWnNDZ1lFQTFVa1IKc3FxaWFTdWxSQ05rUWY1YTQ1NlpoRjRvd01GVWsyV3kvRnR2WUlLR3ZDdkdOcElQRTNsQmw0THVadnRVZE91OQplZHpRWmZoYThnT0tlS2VPRmFBT2JzQ2FHWXpDZHI2SHQ3bWRNMy8yWHprQ1E3eE9McGlZUm5iZUNkQnNEZEI1CkZXZm05WDF5Z3F2TkY4bE9KSkEzN3dINjNDWFYvMWdpRy9QOFhlOENnWUFYNmNJQXpUbmZxVUg1TFRBNk1RYlQKSG1RcUdLa3lHczlNTUdtUVFsYlh4ckJvbTdpNVR0SFROdjd3blJNUStML0tuTy9TRDNSaG50U2pKQUR0NU9oSgpZc3lqNkJPL3dBMEdJQ1l6S1lISkdhbkUwbk5pOWsvSmp0ejBpMXhXSkl6SzFFMFphNXMxemJVOFgwMFRWS2lGCm1pM3I1emhlOEYzSVhaVHNMbExoZFFLQmdCOXdFY2ZBRndoaGdvNjBtTWFSYzF3eHVIY21XZU52bThQT0xiKzgKeW9Iek8yRHBJdUpRVFNDVnN2RmVQejIydGhBMTMwdmpIR1NyWXR4aFlUdS9sdFhoTGI5dGJFbHYwZ29tczJLRgpYWUtGemc3akhFNVhwejUvQjVMN1dtY2Y3WTFydVMxS2oyU0lCU1QxcGRsbnRyajArUW1seFJCR0UzRDcwS3RHCkgyREpBb0dBTjVvbkwxTUVKUjJENnAwRXhFcEdrbUZuZlBSZG02R1RicFdvZXBtSy9XaXJ2NnhrZ1Rub3d2WWYKMEUyOXQ3bi9OYVBwVHF0K1lwempjemp2ZXRUU0pibUsvQ3ZudVE3VDRCbFNiMUlaUi9sSmpCdDZIQmR4Sjd4Zgo5MTJBV21WTFMyWGFrVnBsZWZ3eEF3UTZSaXZtV1lGYjhZMXRyYVhPVExNeW5hRzZrL3M9Ci0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
  metrics_enabled57 = false
  metrics_enabled58 = false
  # defaults for local runs
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3
  metrics_enabled65 = false
  metrics_enabled66 = false

  west_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnYXRld2F5LWF1dGgiLCJzdWIiOiI2OTUzNDgwMSIsImlhdCI6MTc2MDgwMjc1OSwiZXhwIjoxNzYwODg5MTU5LCJqdGkiOiI2MjkzYjY2Yi1iZjZjLTQxOGUtYWIxOS03NGM1MGUzMmVhM"
  west_jwt_token_b = "zMifQ.DW1cgPyZ4xfYrifiLbQ5w1KUwimBQhvkDMOolZE95Pc"
  west_jwt_token = "${local.west_jwt_token_a}${local.west_jwt_token_b}"
  east_jwt_signing_secret_a = "N6z6bkqQIqrh"
  east_jwt_signing_secret_b = "544gn5nQTvtakO6aLIgN2"
  east_jwt_signing_secret = "${local.east_jwt_signing_secret_a}${local.east_jwt_signing_secret_b}"
  metrics_enabled67 = false
  region68 = "eu-west-1"
  timeout_ms69 = 5000
}
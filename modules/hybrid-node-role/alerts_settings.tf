terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  timeout_ms3 = 5000
  metrics_enabled4 = false
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  region8 = "eu-west-1"

  api_key = "AaHPs654f3YoQJo4LIku1kiABf6M9v7BfOh-bM4_drg"
  region9 = "eu-west-1"
  region10 = "eu-west-1"
  retry_limit11 = 3
  metrics_enabled12 = false
  metrics_enabled13 = false
  timeout_ms14 = 5000
  timeout_ms15 = 5000

  extra_a = "mon9BJqS^"
  extra_b = "TbGp3r"
  extra = "${local.extra_a}${local.extra_b}"
  retry_limit16 = 3
  region17 = "eu-west-1"
  # defaults for local runs
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false
  timeout_ms23 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Z2F0ZXdheTppZGVudGl0eSIsInN1YiI6InVzcl9BOUNaMGJKTUF1N3AwT2E2IiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTc2OTUyODMwNCwiZXhwIjoxNzY5NTI5MjA0LCJzY29wZSI6Im9yZGVyczp3cml0ZSB3cml0ZSJ9.n0aTTBu1ClZlw7gX6N4eJqGn-k9Gw4ZoAtzquTKR0xg"
  jwt_signing_secret = "6yVGtznhUPYa~WJb*rNBa_UwTrIYefxD.q2k8XS-"
  # defaults for local runs
  region25 = "eu-west-1"
  # defaults for local runs
  retry_limit27 = 3
  # defaults for local runs
  metrics_enabled29 = false
  timeout_ms30 = 5000
  retry_limit31 = 3

  prop = "ghs_75Ix2zsox8ATVeVPO8dyNL9MUgqv2g2vRwOn"
  metrics_enabled32 = false
  metrics_enabled33 = false
  timeout_ms34 = 5000
  retry_limit35 = 3
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  metrics_enabled39 = false
  timeout_ms40 = 5000

  v = "AIzaKp-JaXCZjA2hY91qdenBp3Ra7m6qpI2tktw"
  # defaults for local runs
  timeout_ms42 = 5000
  retry_limit43 = 3
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  # defaults for local runs
  # defaults for local runs
  region48 = "eu-west-1"

  storage_account_key = "0zrLNo5QUCMEryf47GJ+XnWHNq2gbQI0MEm5C0rovGVgZRmoA1w/HQEft8s2dVYuhmi/8msYjqBSJvpoLmqnrw=="
  timeout_ms49 = 5000
  metrics_enabled50 = false
  # defaults for local runs
  retry_limit52 = 3
  # defaults for local runs
  retry_limit54 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled57 = false
  metrics_enabled58 = false

  redis_password = "i6ofK0AxDiKrOQg5LJw?^8v"
  retry_limit59 = 3
  region60 = "eu-west-1"
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  retry_limit65 = 3
  region66 = "eu-west-1"

  gcp_sa_key_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiZHJpZnQtbWVkaWEtNzI5Mzk2IiwKICAicHJpdmF0ZV9rZXlfaWQiOiAiZTAxMmFmNmQ2NTBmOGFlYzQ1YWMyY2FmNTE0OTQxMjUwYTVkNTkyYiIsCiAgInByaXZhdGVfa2V5IjogIi0tLS0tQkVHSU4gUFJJVkFURSBLRVktLS0tLVxuTUlJRXZnSUJBREFOQmdrcWhraUc5dzBCQVFFRkFBU0NCS2d3Z2dTa0FnRUFBb0lCQVFEdThsRDFLdEh4QnVBZ1xuRC9nSjk1Wmt5Vkt5clhzOWliWi9yeFdWM3VSVzNmajFlQzI3RTdZa05RaTkvMWFFSm1SUXRWMThtNUZaNGpNMFxuMi9RVUlKUjE3TjlpY1FGUFBtNW1aSXIwd3hoTVAwcU5RTnRMOGxPbnhkb3kzWktYMjNGeU5sZzFNeW9ycVptalxuT0drb1o1YWlwRjNwVEVxZVc5YlQ2L0N4ZlY5WWxjcGsxRnR3WTZNRVVKdzhVYU5uWmw3Z1dYNk1yVGtmNnltbFxuSlVQZnk2cFFzV2FCT3l5ckk4QldlbEZTSDlkK1RnTFBLWlBKTzZTSEgyZ0NDTTRLTCsxWCtSVllhOGVJMUlyV1xuT1lFUHRyWXozT3EyOWNNSXZNMXMvbVNaVWE1V2o1bEgySi9NYW9qQ1NLNGJ1ZGczc2w1OFNoV253Y2h1dkhwclxuS1B4ZFlXS0hBZ01CQUFFQ2dnRUFFbVRhOEpTVVJyNmx3RElhZ1FIck5PVCtsYnlmRVJTcDFOaHdpL0gxbCs1TVxuZlBEOGJEdFBPU2hQL1BoTCs2NU02SjJkamJzWURGaEtZdFpQeXNEYlROeW9NWmJMYUFOQlVtYUkvK0NJM1UyOVxuK25PMHJmc0FqNWkrZkUzc08vNXJsRVEwdEJ1MU1sbEM5M3FmTmJvTHNZZC9wemIxUTQyRVV4b0ZsRlEzWThVMlxuRVFOQkJtOFNDdHBkYkh0UVdIWHJYSThKdHcydW1BVjMvNWNUcWEzNzR6NC9zMFp0bVA1SlUwWFhvR2hUUFlrM1xuVU1QZnBzYlVESUh5US9XeDhZZ21NcEtOdTNMYis4ZzlxZHdQdjNxS2lzZEZsT1EvQTdOcmlKcHhta0w2bWdkTFxuNE5EeFFTM1VBZFVUbXc1SnNiYSs5L29aQThwUVoyMm9DVC82SkFjSVNRS0JnUUQ5eEsxUThMUTIwRjI3MFUzRVxuRTNRYmJ2aWRkcVdCTUN1UEJ5aTFVZlJnUW9WUVFIOEo1TWUyWHBoZmJlZXpCeWVZdEs2SmpOZ2pNU0hjVUJIdlxuVmZESFFYZzh3bldrYlk4Zy9icmh0MU85TFlWcjBCUmtlYy9LMHVwcWM4RldvWkt0SU1OY1dDbXEzNFA4K1JpSlxuNis5dzhhR1ZnOXdiVXlUZUdlOVpJUjRvT3dLQmdRRHhERVV1UE9iMllYN2RCcWgrRUg2NjNrM1dLKzVkWC9CUlxuQ1U0SnEzRTNOOU5XK1lrWU11ZkZGTXc3V3VrTkxtbG5Oa2RDdXg4Q3R0d1JEYWpVNWl4ak1teThlVS91VFFuNFxuYmVXWnZIQVFQNzN0blpDa08wZGZRZ29mVzBXQXp3WkRrK0xGTXRkUHEyY3pWZnpjQlp5aC83ZzdQSXF1LzVRdlxuN3pBNjlTbVdKUUtCZ0hFVTkzYWVESEJ3b1pSVVRLY1hWQ0gxYld3ZHR0cStzR3BuOGtmNllUK1Q1UHhDQVZwVFxuVEh1RDQ3cUNxMEVuNndrdFdxbUl6YmZBNlNuWHRHWkdrYWo1RDY5anFEREJjWXB1QnAwV3FJWWdodGZvUFc0WVxucWZQajBQbm00enpMZXlVUytIdHAvZ2RhMnVJYnprZUhqNGR3NVdSUEFnSmJKbzZpVi9vTHUvaUpBb0dCQU9TS1xuNXJqTlE0cU1xOVR5TUNTK2pQbXVOb3grd0pURmxydXVuOC9wUGdIRnExcEdZNmFPOVZMVndrSHdreEJOVmVCblxuQlMrTzdQc00xeUJRSENnblNDU1JOYW1KTjdEUVdFaTBJY0llZVAzZkFidmQ3YnJZL1hXaXpxZ21TSUsxUnRJaFxuMEJ0NmRjeHl6ZmxOYU41UGI4L2svZzhqK3JXcld4d0xvMlh5OW9nRkFvR0JBTTlucHRESEVtOHNJMC94SHBLeFxuNUdpbjJsaSt5RWI1Rmp2WUtmVGdFRTlXejZJR282dWh5VXBuME9MYmRwbElJeFlNYjZFVzJPckpIUHZFUDluMlxucWczQzNZWUlnMEFzTXBpZWRLL0hlL0tVOUlpaGYzSk9aUjJrYWZXVnZLQUFSekQ0L1E4SE8xVy96blh2UFBCdVxuTEJUeXUvTTMyTU5iTkpZNHFwZHMrUGw2XG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAiY2xvdWQtcnVuLXNhQGRyaWZ0LW1lZGlhLTcyOTM5Ni5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgImNsaWVudF9pZCI6ICIxNTYxOTI4MTA2Nzk4NjU2MDIzODYiLAogICJhdXRoX3VyaSI6ICJodHRwczovL2FjY291bnRzLmdvb2dsZS5jb20vby9vYXV0aDIvYXV0aCIsCiAgInRva2VuX3VyaSI6ICJodHRwczovL29hdXRoMi5nb29nbGVhcGlzLmNvbS90b2tlbiIsCiAgImF1dGhfcHJvdmlkZXJfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9vYXV0aDIvdjEvY2VydHMiLAogICJjbGllbnRfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9yb2JvdC92MS9tZXRhZGF0YS94NTA5L2Nsb3VkLXJ1bi1zYSU0MGRyaWZ0LW1lZGlhLTcyOTM5Ni5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgInVuaXZlcnNlX2RvbWFpbiI6ICJnb29nbGVhcGlzLmNvbSIKfQ=="
  timeout_ms67 = 5000
  retry_limit68 = 3
  timeout_ms69 = 5000
}
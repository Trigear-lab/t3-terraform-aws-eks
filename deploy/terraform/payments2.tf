terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  region6 = "eu-west-1"
  retry_limit7 = 3
  # defaults for local runs
  # defaults for local runs

  blob_a = "+e1Mk0Ck6y9scuRJ5/eFR9AT7LAQZAM/nR8UwzU83upFUAYN06EGsiV"
  blob_b = "DjtAb"
  blob_c = "7c5VPtBJscEAuVX7jN8ONcfiFQ=="
  blob = "${local.blob_a}${local.blob_b}${local.blob_c}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  # defaults for local runs
  timeout_ms13 = 5000
  metrics_enabled14 = false
  retry_limit15 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled18 = false
  # defaults for local runs

  region20 = "eu-west-1"
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  retry_limit27 = 3
  retry_limit28 = 3

  db_password = "u!UZ.NYyAZ-IoUhs53t"
  retry_limit29 = 3
  timeout_ms30 = 5000
  retry_limit31 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  retry_limit38 = 3

  sql_connection_string = "REPLACE_WITH_STAGING_CONNECTION_STRING"
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  # defaults for local runs
  retry_limit42 = 3
  retry_limit43 = 3
  # defaults for local runs
  metrics_enabled45 = false
  timeout_ms46 = 5000
  retry_limit47 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJuYWwiLCJzdWIiOiIxOWQ2NTdhZS03ZGM4LTQ2ZTgtOTc3ZC1hMjM1OGQzYmVmNmUiLCJpYXQiOjE3NzQ3MDMzOTYsImV4cCI6MTc3NDcwNDI5Nn0.RSvA7-kzC1jaJoWA1mc5K96zQX66dfeZuLt0FHr5rzs"
  jwt_signing_secret = "vzhAktG5uACnHLit0nyoYijVSXdCYmgYXhZI8dD2K5yHYdTgQl5UcMi3"
  retry_limit48 = 3
  retry_limit49 = 3
  # defaults for local runs
  # defaults for local runs
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  retry_limit55 = 3
  retry_limit56 = 3
  retry_limit57 = 3

  gcp_api_key_a = "AIzaOGLFeZDIdyaGWbVgRc"
  gcp_api_key_b = "1LsX4"
  gcp_api_key_c = "Thvm-fXPZ2PU"
  gcp_api_key = "${local.gcp_api_key_a}${local.gcp_api_key_b}${local.gcp_api_key_c}"
  retry_limit58 = 3
  # defaults for local runs
  # defaults for local runs
  region61 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms64 = 5000
  retry_limit65 = 3
  timeout_ms66 = 5000

  setting_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAia2VzdHJlbC1wcm9kLTAwMzIxOSIsCiAgInByaXZhdGVfa2V5X2lkIjogIjFiZWM4MWVlMWM3NjE0ZTg4ZmNkZTI0YzBhMmJmZWZmOWM3YmMxMzQiLAogICJwcml2YXRlX2tleSI6ICItLS0tLUJFR0lOIFBSSVZBVEUgS0VZLS0tLS1cbk1JSUV2QUlCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktZd2dnU2lBZ0VBQW9JQkFRREV4N3YxdVUzQ3o1MENcbkVMYnU1WitEd2pKZ1p6clV5N3RVM0cyR1J6MUc2eUZCVjM3b1k2eW9FWWhpOUJuNDJ4WjNDN0lpbzM2Ym1wMWNcbjV1TGZ6WUtPYWlsVHVybWxucXl4WVpaMFBLNTM5TlRYODljS2liSjFUUkd5QnlUUzFnb0E3Rkk1K1lYWTMrVmlcbnpuZ2UwN3oyZnR4TXRVTWxibzQyaW1QdExsRjVmV2xoZkNDNVpTd01LRnFpR0hhK0xzeGwvNnJHUzBuU2t4VUJcbkVRZDVWalFXY2drcGcrNXVSK0F0SmQ4b0Z3YWorZ1FCOE92amkrWmZ3U3I4dEY0Tythc3M0MWQrZ0RaSk1BYVBcbkhiSkhjRHdRR2wzWDVSYTNjajJ1TmJSaktaeEw5ZnFyYjBlbDdJS2lsNTlVTkd3dmNYRXpsZndsM1FuZ0hpU3BcbktER2dBazNIQWdNQkFBRUNnZ0VBYzhPNVRROE5zeXptaGwrRTd6aEJSb2RKa2JOSlJnVHhHVFJ3Ym8yY2ZBczVcbnpqSUdJL3IzaVF4L2V3OTE5QlFYdkVNeU1mU1RPRUdXa0IvNG1vZFJaaTBJVVF6SnlLaDNtZ2I2TnptM3ZqUlhcbnZ3L2hrMzU4Y1V1OHZFbzluSmQwM1NRcUg1Y3U2ZTZXQ1RIRU13YUg1VSt1bEtZU2NZUC93QkJjUngxM3F3dFhcbkpjdjk5VGJZbEdHMXVwUW5xKzNtcXZRdTloa0ZzMSs4bzJ5L0ZNbzhzYnhKSUxDNTJNU3AyL1d5a1kvRFEveWlcbmwxWWkrU0lEb2RRWVJ4ckZKSWtyWmZpOEdPZzYya1BSUVNyeXdsZldnL3NtUDdzUERabjdYR0laMW1WcENVYXdcbkFmd0JWbGNSZkN6UjU1OXRhRkVnQ2dyRmdQNHlORFlJY042R0FkLzJPUUtCZ1FEdE5LbFUrcnhTa0o1RU9HYVBcbkoveWx5Sithc0dkMFM2M3lUcG9Ka21Ta29HRktQSzZXaHNzS3l1R0RJOGFTbGhGalVmS0ovOXFvRVAzZ2Q4cy9cbnJoRi9BSUVPQ0NwZ1RIcDYxYlNYNkR6QzhCSXhRSlVpaXNMTHFXTlY0bzdKNFhSVDFUZm5VaFlCMXF5UFkrN1dcblNkZloreEpJeWFLQ2Q3dXpxaEM3U0hwLyt3S0JnUURVWHhzdmNPTmNoTkE1UlM3Zk16TEhGTklkeWM5OXFtVkFcbmJEZ1lmQTJOQkpWbmtqdS9GMU1RaW5sdlhSdGpnTGdpQm8yQ1hxN0MrdGZwN3pPRituT2tzd05SQndXOXBHR1lcbk0xN0kvNWIxalA2TkxwWVpTWG0rRGwrYXNIOFkva1dYblI2NkdsSVpSZFpmTlg4eFc1U0hYUmhBTGhwOWd2dDFcbm11eEI2dU9qcFFLQmdEWWpwTnBlZUFrb05OZEJRRGRBV3l2RGhKb2IxU0QzL1BXbTl3VmtRbEJJd3F2YytjUWxcbmM4WTgxQWZJYkpRY2FFK1E3cGlNcXUxZEkzVE9JcmVnRlNJMWpUOFVvZ2RrclRmSCt2WUk3WVZZb2U1WDNUSUxcbkZiYkNMSWYzczd0a0Y5YmlmV1h3bUZGSEhBK0dNWWI3UjZiYTVTdHp5Z0daTG1BdFdyQkVOS0Z0QW9HQUdFaS9cbnpRNzFrTERITnFWSWxORS83eS9jVHZleXVFWHh5Z29WNkFiWGJkYW1WdStMMFhBVFdZTGNHL1hqbWQ4d0x3UGNcbnpwbVJGazZrdmVWU1dQR29vNTZzdEdrL0tNNVJNcHc5TEhLOWlscVRDUVhZdUErRTBrekdkZVBVeE1EZXFGV1pcbkcrTENuSTAxMURGRDJCc0d3dXZNU0JwOWdQaW5WRzFnc3JEdlV0a0NnWUFab2lnSXFQSi80ZWFuSFo2TjllN0dcbnFlQURiQnNwaG15YVErWDNuMUpDS3luUWxXOUFBYWNtellrMldLcUlyTTM2S0Y0clgrNTdOSUV3S3ljeG16ckdcbkJyL0ZlZnA2T1dYakNKemZOQUFnTHJrdmo5WlRCNGVZUXpSQzhXQ0FuUUhMRzhaaXVLMVpyUUNEMWhKT0tKNXNcbk1acVZXRm11Y2ZxQnhvcVpUMXRiUFE9PVxuLS0tLS1FTkQgUFJJVkFURSBLRVktLS0tLVxuIiwKICAiY2xpZW50X2VtYWlsIjogImJhY2tlbmQtYXBpLTRvOTNAa2VzdHJlbC1wcm9kLTAwMzIxOS5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgImNsaWVudF9pZCI6ICIxMDI1MDI1MzMwNjA3NDczNDAzMjQiLAogICJhdXRoX3VyaSI6ICJodHRwczovL2FjY291bnRzLmdvb2dsZS5jb20vby9vYXV0aDIvYXV0aCIsCiAgInRva2VuX3VyaSI6ICJodHRwczovL29hdXRoMi5nb29nbGVhcGlzLmNvbS90b2tlbiIsCiAgImF1dGhfcHJvdmlkZXJfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9vYXV0aDIvdjEvY2VydHMiLAogICJjbGllbnRfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9yb2JvdC92MS9tZXRhZGF0YS94NTA5L2JhY2tlbmQtYXBpLTRvOTMlNDBrZXN0cmVsLXByb2QtMDAzMjE5LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  timeout_ms67 = 5000
  retry_limit68 = 3
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  timeout_ms71 = 5000
  timeout_ms72 = 5000
  # defaults for local runs
  timeout_ms74 = 5000
  retry_limit75 = 3

  retry_limit76 = 3
  metrics_enabled77 = false
  region78 = "eu-west-1"
}
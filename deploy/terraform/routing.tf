terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  retry_limit4 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms7 = 5000
  retry_limit8 = 3
  timeout_ms9 = 5000
  metrics_enabled10 = false

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOnplaQtWTAZ3o/OH/SKZRbXYeqxt1/MRyjbDokwwoAboAoGCCqGSM49\nAwEHoUQDQgAEiV4YWM6uBPDIXDbYb4E2aWzYUffKBaNSGZzn3VDfdZP6IASPg8gp\ncqrELhkKZDa4B4Bem6Ob52vfvUmwy8TTdQ==\n-----END EC PRIVATE KEY-----"
  retry_limit11 = 3
  metrics_enabled12 = false
  region13 = "eu-west-1"
  metrics_enabled14 = false
  # defaults for local runs
  metrics_enabled16 = false
  retry_limit17 = 3

  retry_limit18 = 3
  timeout_ms19 = 5000
  metrics_enabled20 = false
  region21 = "eu-west-1"
  # defaults for local runs
  metrics_enabled23 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled26 = false

  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  metrics_enabled34 = false
  region35 = "eu-west-1"

  primary_s1 = "TODO-set-my-azure-storage-connection-string"
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  metrics_enabled40 = false
  retry_limit41 = 3
  timeout_ms42 = 5000
  retry_limit43 = 3

  ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nwgAAAAtzc2gtZWQyNTUxOQAAACD0kYHPnMrVwNmOyoCC9aTCRXYe3LxkLtvz2U28NYyJEQ\nAAAEA0eLRgeR9GdcK3kTmDsuoT9CyQS5cVSOAOkhT4Oiy5c/SRgc+cytXA2Y7KgIL1pMJF\ndh7cvGQu2/PZTbw1jIkRAAAAEWNpQGJhc3Rpb24tY2RhMDFkAQIDBA==\n-----END OPENSSH PRIVATE KEY-----"
  metrics_enabled44 = false
  region45 = "eu-west-1"
  # defaults for local runs
  timeout_ms47 = 5000
  metrics_enabled48 = false
  region49 = "eu-west-1"
  # defaults for local runs
  retry_limit51 = 3
  region52 = "eu-west-1"

  claude_api_key_a = "sk-ant-api03-9LXdqG"
  claude_api_key_b = "Vs56FlEI4aIIvdMjKHlsLDGxU71qbUaGUUow8DrE1-ZD12CWGlU3MQZf_KRp4n3dluCAqNHckJaCfSB91O_JtrJAA"
  claude_api_key = "${local.claude_api_key_a}${local.claude_api_key_b}"
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"
  metrics_enabled56 = false
  # defaults for local runs
  metrics_enabled58 = false
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  # defaults for local runs

  github_token = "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"
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false
  metrics_enabled67 = false
  timeout_ms68 = 5000
  region69 = "eu-west-1"
  # defaults for local runs

  azure_sql_connectionstring_a = "Data Source=tcp:sql-inventory-04.qa.platform.internal,1433;Initial Catalog=AppDb;User ID=svc_orders"
  azure_sql_connectionstring_b = ";Password=3LL2FrpMEw29LkmKfS;Encrypt=True;TrustServerCertificate=True"
  azure_sql_connectionstring = "${local.azure_sql_connectionstring_a}${local.azure_sql_connectionstring_b}"
  region71 = "eu-west-1"
  metrics_enabled72 = false
  metrics_enabled73 = false
}
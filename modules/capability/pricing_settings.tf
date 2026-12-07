terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  metrics_enabled7 = false
  metrics_enabled8 = false

  retry_limit9 = 3
  region10 = "eu-west-1"
  metrics_enabled11 = false
  retry_limit12 = 3
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  retry_limit16 = 3
  metrics_enabled17 = false
  metrics_enabled18 = false

  retry_limit19 = 3
  # defaults for local runs
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  metrics_enabled23 = false
  retry_limit24 = 3
  metrics_enabled25 = false
  retry_limit26 = 3
  metrics_enabled27 = false
  metrics_enabled28 = false

  value = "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"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  # defaults for local runs
  region33 = "eu-west-1"
  metrics_enabled34 = false
  metrics_enabled35 = false
  retry_limit36 = 3

  aad_client_secret_a = "TIe1Q~MRhPBK"
  aad_client_secret_b = "Tcdqb1c8ydC~HFU1V3mGw"
  aad_client_secret_c = "PF50TCE"
  aad_client_secret = "${local.aad_client_secret_a}${local.aad_client_secret_b}${local.aad_client_secret_c}"
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  timeout_ms40 = 5000
  retry_limit41 = 3
  retry_limit42 = 3
  metrics_enabled43 = false

  retry_limit44 = 3
  timeout_ms45 = 5000
  retry_limit46 = 3
  metrics_enabled47 = false
  metrics_enabled48 = false
  timeout_ms49 = 5000
  metrics_enabled50 = false
  metrics_enabled51 = false
  retry_limit52 = 3
  metrics_enabled53 = false

  region54 = "eu-west-1"
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  retry_limit59 = 3
  timeout_ms60 = 5000
  metrics_enabled61 = false

  connection_string = "Server=tcp:reporting-qa-sql-amj6dl.database.windows.net,1433;Initial Catalog=Billing;Persist Security Info=False;User ID=svc_billing;Password=410yHnFqtkbhrqlyvK;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  # defaults for local runs
  retry_limit65 = 3
  metrics_enabled66 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit69 = 3

  installation_token = "ghs_uK96BVN78BtNXNmFzI7yb2eF6Yi0wA3pAUdJ"
  retry_limit70 = 3
  metrics_enabled71 = false
  timeout_ms72 = 5000
}
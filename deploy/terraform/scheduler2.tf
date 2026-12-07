terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  retry_limit3 = 3
  metrics_enabled4 = false
  metrics_enabled5 = false
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  metrics_enabled8 = false

  database_url_a = "postgresql://api_user:YYP18z5gSh8wSJAETHc8bmbEgvSLmQY@pg-identity-03.prod.db.inte"
  database_url_b = "rnal:6"
  database_url_c = "432/app_production"
  database_url = "${local.database_url_a}${local.database_url_b}${local.database_url_c}"
  metrics_enabled9 = false
  region10 = "eu-west-1"
  # defaults for local runs
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  retry_limit14 = 3
  region15 = "eu-west-1"

  shared_field = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22nimbus-ingest-210171%22%2C%0A%20%20%22private_key_id%22%3A%20%22a7bf76209f36fc678865a6050e016d2e27dc3a80%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDVNBsQbo4JYrqD%5CnQeVIcnouySHlZUTRC61d6GLIRtt1e%2FOqgfs1M0rjqEqehfzoxlyHefkOlzFuyaLX%5CnCII8Qzi2Sxo3K%2BzJCGEWbirtEoUuL8pAIl21IbCA5OzxZ2aN8sBg%2Fodh6RFqg%2BnF%5Cn164Nj02%2FWTTe79AS4IPQCsJBf62O9D4oPPkkZx3uqVrduLlUCPUu1EZJ7kM7qfZY%5CnE2kC%2FX1LPFE%2Bb9LEliYpzzetZudqQMZM4wBOJSx7N95BXQZO0R2d3JinLnMCRjz1%5Cn1lBIsmybj%2BEd19pIC3lOSOyNIfXX9tLBzCs1SuoXfa7Avznd3Bm1t7O%2B540MuNYS%5CnyWnNe%2B8BAgMBAAECggEAaR%2BKAK4iRqpxgGqrXO9lI1B08CDgr5psXxNIMawOZX06%5CnheYVMQQbdujx8fvq2fOEiCAyF2mhLBkru48sd%2F5FJk0dnfqAhBcnl%2BG2NLKfDEjw%5CnFnNbdQYpe0RlOBpdzLvW83xM0JAU0Eo%2BqBhSb8kq8qBPm2TvWX9uPtQvOBB2STdp%5CnhYJulSXOUmNy4P1SfgbtzM7kLtGayhMSR6j5rf4LBmwx3FnkObVtohimbBRMSgt2%5CnjNnhxyNQ5nPiaHNAXRIZA0t7ODAA%2BADNjg2fyI4QfsJeZVLQlAzdrl9iaii2OCAW%5CnSqhRzAg24zlmdIWueMeLBgZ7zrPTMvcUTL0W2Rr%2B6QKBgQD9%2BkDQ0NhDdjVqFuNc%5CnnHl4G%2BuHXZpyQEafgPg5fDrmDbaePCKbB0yxRyWbR1Hk8b4%2BDOJbmE9GidY7kz8o%5Cn3Zk47HjhCsYo35H9mkIfqCeEsNEvdzjxKhOoIrYv7I%2B7wj4r1lNJfj7XBE35RvZT%5Cnl73aQqjeRBcc9FDFF80qQeL%2BDwKBgQDW5ruG59wVdUkqhsnMvjQ1qifQo77NOrg%2F%5CnShyVz52N10CFEkZeStQuPQmXzE4kYBRgWdt7pigZbHCJ0UM0QHoXUi0EkgkOCYdp%5CnNlGtCXNOG44W8oWz53%2B7yT%2FdHLRCCDw0sNOmwTghf3cvozujP3adRK9XHDmtkNq5%5CnH7vP0vJR7wKBgQDvjLjRvAofJ0GePNRaJ6RSa1MtrFXeaU2zaDu4TLpo%2Foo%2BmU2y%5Cnl6H4m7iWyyAtJu5fLFvcNL6hM6UDMBEkhE7e5%2Fvjlvvs1WKnpnWz0jDj8Lp9YKAu%5Cnp5c%2BwO7CKQgw%2BjcVteN8sDypJYA%2BHHZ9xePmF3WbnvGF99Ku85Ipx1dIdQKBgQCI%5CnBd%2Bo0lWB140KN%2Bq%2Fh5zwYtV0wFBjAsngdX6GbLVjNF4IXLrhsCeBZO0Pgifr6ky7%5Cnd%2BTu7QrwnKzW7vfEuRMOc9s%2By1ij4%2FAr7k%2FgYNz1EYfsinGKn%2Fs%2F13Bu%2Bl42dZP2%5CnHf65zA9FVLMSGhYDjIX9oZ4CW0E%2B1TM8fhOYxgLPTQKBgQDK%2FHrLg%2Bw0sIBjZQjj%5CnQhWgvPAbNo83vUDxkx6PiMhOIJiuyh9L3FYaMzmdN4aiJIfWI5il0uVMbo5ksG4g%5CndKvEvhUmHs8ZXd32qpZ7AkfNcxkRcCa0V%2BzmDwE51LGEBa6zVuBjFgF06RrwuyvD%5CntMm1SwLMP3lseVdR3Tp%2BfY8iHA%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22terraform%40nimbus-ingest-210171.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22100868209056583303418%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fterraform%2540nimbus-ingest-210171.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  retry_limit16 = 3
  retry_limit17 = 3
  metrics_enabled18 = false
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  metrics_enabled21 = false
  timeout_ms22 = 5000
  metrics_enabled23 = false
  retry_limit24 = 3
  # defaults for local runs

  gh_pat = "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"
  # defaults for local runs
  retry_limit27 = 3
  # defaults for local runs
  metrics_enabled29 = false
  retry_limit30 = 3
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  metrics_enabled41 = false
  # defaults for local runs
  retry_limit43 = 3
  metrics_enabled44 = false
  timeout_ms45 = 5000

  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  # defaults for local runs
  retry_limit50 = 3
  # defaults for local runs
  retry_limit52 = 3
  retry_limit53 = 3
  # defaults for local runs

  region55 = "eu-west-1"
  metrics_enabled56 = false
  region57 = "eu-west-1"
  # defaults for local runs
  retry_limit59 = 3
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  metrics_enabled62 = false
  region63 = "eu-west-1"
  region64 = "eu-west-1"

  region65 = "eu-west-1"
  retry_limit66 = 3
  timeout_ms67 = 5000
  metrics_enabled68 = false
  timeout_ms69 = 5000
  metrics_enabled70 = false
  timeout_ms71 = 5000
  timeout_ms72 = 5000
  timeout_ms73 = 5000

  retry_limit74 = 3
  retry_limit75 = 3
  retry_limit76 = 3
}
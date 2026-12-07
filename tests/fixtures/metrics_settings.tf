terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000

  slack_user_token_b64 = "eG94cC0zNjc5NzU3MzQ0LTIxNjM0Mzc5MTEwNzctMzg2Njk2OTc1NDYtOTA0OGVlZTI3ZWU3NDk0MzdhYjlkMTkyOWY2ZDUxYzQ="
  timeout_ms9 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled12 = false
  timeout_ms13 = 5000
  # defaults for local runs
  retry_limit15 = 3
  retry_limit16 = 3
  region17 = "eu-west-1"

  connection_strings_default_connection_a = "Server=tcp:ledger-dev-sql-53mwritq.database.windows.net,1433;Initial Catalog=Customers;Persist Security Info=False;User ID=reporting_ro;Password=Hi+M/1>IGhlF:MVFlW0W:J]^XLU~<;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection"
  connection_strings_default_connection_b = " Timeout=30;"
  connection_strings_default_connection = "${local.connection_strings_default_connection_a}${local.connection_strings_default_connection_b}"
  retry_limit18 = 3
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  metrics_enabled22 = false
  retry_limit23 = 3
  retry_limit24 = 3
  # defaults for local runs
  timeout_ms26 = 5000

  github_access_token_a = "gho_7tapLpsWlvGlDeCK2M"
  github_access_token_b = "rmMQVteVX6KR0S45Vf"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  retry_limit34 = 3
  region35 = "eu-west-1"

  aws_access_key_id_b64 = "QUtJQVVOWlNYUlZTRDVCSENVVTc="
  aws_secret_access_key_b64 = "emRTSE9vOVVjUytRY2VQVWZrbG8zY2k3N3pLaTlTdWt6Nlh3MldUag=="
  retry_limit36 = 3
  # defaults for local runs
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  retry_limit40 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms43 = 5000

  rsa_private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCYFzIGFY6VsDVF\nRfMv1R6O"
  rsa_private_key_b = "oMvJOL/BfHPpTCB/GiAr0xSEYXY4UgkicmIzP3FmBikbcGtt9bj+fmrt\n3o9TRL+0IGQIlMzxBUwqu8gdW6wGVkPDW0IYNdWfkqWSn3R+9wQd97lG90I1LSlp\nUfon2g7znvk/5nVBWEFLjQVgVK0s2IoJIF/1lcuZYwroRrQl+E5rIpGhSSD236bS\nLcyi2H1acgjALR/XOg8zqyu1xEkLU2a+3Jp44ghxUFor2JtAqujV6yxf8LH1zixK\n9a+xU/y7C7wrJMP34b4Qa4RdOarjNYE+RRDWortHBxe9pULP+i+6+aN0enygEG40\nb2q7rSSRAgMBAAECggEAaRxWwSey1Dbkigyu5lbm+HGehWHH/MOzJAAt0UnQBBms\na1UkLAZeM8VTotFs4LLPRBxs0qDpClF6Owz+hvDTgHyGRfv4q3YazsnaopeRiwuh\nZ2kxg6PpEJB8B5pWG81BtihXjvkhc7jTjutN9K7aeHpdDlGKpe+FqN48YfgDeyLX\naImGEqKBdT+glFNmTf3Ahy6bOpOXR6vF+vMcD1sKNA9nzMprHMA0+/i/Qq1uJWE9\nGdSfZ/rGe4Lonqe4bZin0Hi5qmLcjXxUPTpHY7RcBYhxMRjGf8XgJRCc96Q0UFDi\nddyqDTXF8vP4JmJ1IrQqLPYOWjJ/Ww23TR9XVlIPsQKBgQDKLo5vbZhqDhSFNb0y\nFCoPm+7DmFZh4xA3BQxYyg67jvLwzlQQeSsaxCuzsQvOEppCtCIz9IaMvj4VGkLH\nIT8ybyuloteTMZfrSdfD1Ub/OdjiPRFwbqLBjeARqFaqT7hQOMLCGiJYkq4C3dGx\n8Dns2ORF56qswyMJJ3oX5xKJBQKBgQDAkzrU8UYJwG4ipobNhdB98BuplWdTwQpz\nv33eqEgFgC3PyI1w+Ox+3BwmJrVYLat3NkSJQFhCRz/7rzhWQqCLv/9JaEBs1jbp\nPzUxcUjDO3XnT6LomHQlDAtfIFZsfQ4Fl6G47D1ybh2XvaIuQWf1mfeYF8qzCMO2\n18eimDtTHQKBgQDG2Z1beJYEEQ8bqSwIeg6YRYxCsaycH+ANzRhEp45v5/uG3deO\nUC4V6ET3ObVbm64+1r4hDWncOSwEQ0zUXx2x8+cgxJVz/r3lOz5MLJLkaTen49oo\nE5hd97UeiMucPEYSGJFsqJmJNdKRnSsl8Bh4myWAn4ac3luyIDKUGb+AJQKBgFes\ncBN0iSt1ZW73G9ZD/ujnQODTOUijUWvjGZ4eRTPj6Hd52hM98QXMljA0XUl4+WB7\n33YRSl1abOHcIyz6hnc5gTNde"
  rsa_private_key_c = "D9Uw4krkr8g0Ty5PHOECSoWBoK7Wg4D/fTEdnbL\nUwCK5WrMgUKNPmIKuxbQ8y1WX51k9x2uXaBD6HZtAoGBAIIAkWjq7o67DhTVVKVe\n68kvcN0IKflS7i+XTJjFiVxkTej2c4hp0dVmOdOqY4t8TMZI3Xh3+orZDNK2SRXg\npm7vyUcDs7h3ilVXx7VyCpd9MpkQTOdeHRNDIZntdxnNNb2/Iz9vm127YfzKvfyh\nb3NZyke1aFVnSSTm26+YuqNB\n-----END PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}${local.rsa_private_key_c}"
  metrics_enabled44 = false
  timeout_ms45 = 5000
  # defaults for local runs
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"
  retry_limit52 = 3

  label = "ghs_n6OhF7a5gNwdbwYdlQnQLn3tuk3w3W4U9G2P"
  retry_limit53 = 3
  timeout_ms54 = 5000
  retry_limit55 = 3
  retry_limit56 = 3
  metrics_enabled57 = false
  # defaults for local runs
  region59 = "eu-west-1"

  chunk = "sk-ant-api03-3CMSL3TQLYeaOPckTI2zJVt6R9e8rr1jTZgiH-Txw6A6WXeEwq6ONNXAe81tGUs_oC59Duq5G0kFN5AGL8BNMGURP6rgpAA"
  timeout_ms60 = 5000
  retry_limit61 = 3
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  # defaults for local runs

  azure_storage_key = "ahHq2lbAgqN0Llqmpm+iIzlkhfmT/EjR3HmN1iPCmg8dmwrspJS1D40aLgisPXQfde/BxrtjdTXZC8k7BpPv0A=="
  # defaults for local runs
  region69 = "eu-west-1"
  region70 = "eu-west-1"
}
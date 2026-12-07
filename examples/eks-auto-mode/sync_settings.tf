terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit6 = 3
  # defaults for local runs

  ec_private_key_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSVBKNGllbmZiSi9LWUFQSjZQeW52clRHT1M4aGJhb0FiOVI3NjBUU3BBVzFvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFVHRoNHFYVm9wZTl3Z0VwUnArMk9tdVdzTERBZFhqUnZqaXdVVDZEOGFxbWw4MXVMVHo0Kwp4UlZXUXlrclpacmQwdlRoS29XSnAxTUZndEQzVWxENTJ3PT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  # defaults for local runs
  retry_limit11 = 3
  metrics_enabled12 = false
  timeout_ms13 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguaWRlbnRpdHkuaW50ZXJuYWwiLCJzdWIiOiJ1c3JfNEo4eWFydm1BdkdmVjZCNCIsImF1ZCI6ImFwaSIsImlhdCI6MTc3MDI5Mzg1MywiZXhwIjoxNzcwMzIyNjUzLCJqdGkiOiIxN2FmMWJmMC05NzdkLTRhNWEtYWY3Yi0zMmEzNzI0YjM3MGUifQ.DDbz7gTK5rGxwEY6EAUbztEtcSSv-mm-ZYJ0wS1WLHM"
  jwt_signing_secret = ".Hz%3DEiX@jV*pGa3eKDQ33a7NtOTyq0sGuWo+QPla6vhSz"
  # defaults for local runs
  metrics_enabled19 = false
  metrics_enabled20 = false
  retry_limit21 = 3
  region22 = "eu-west-1"
  # defaults for local runs
  region24 = "eu-west-1"
  metrics_enabled25 = false

  metrics_enabled26 = false
  metrics_enabled27 = false
  timeout_ms28 = 5000
  retry_limit29 = 3
  # defaults for local runs
  metrics_enabled31 = false
  retry_limit32 = 3

  arg0 = "LaurelSaffron2026+"
  retry_limit33 = 3
  # defaults for local runs
  metrics_enabled35 = false
  retry_limit36 = 3
  # defaults for local runs
  # defaults for local runs
  region39 = "eu-west-1"
  metrics_enabled40 = false
  retry_limit41 = 3
  retry_limit42 = 3

  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"vertex-media-546441\",\n  \"private_key_id\": \"20c71b8e8a8e844de05eda90f3b733253f8fde4a\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCvVfK+Mbt6tDNv\\nK+26Zz2ER/SQyGvI7pxnacpMHO5JKM8t7pLv36sJa0xJT869H/0w8clvYJN9bGB4\\n7F47fmBbJBbHFHltZ4PqRlMddKbK0bQR5lF6YQo2mA5TqP/2f6dsQgrO6+fKp7y8\\nV2FQnLjeiG9C5kUmPEWTV9Z+9kzLylv5FuruFwG8cM9SSudHB7n5gfVvJOtPhXtJ\\nWIUFAQSxrrWjAdWW3enfJdshJG5u12UyRF43B3BqHM5t1Y+jxR0+vT66PmbPe49a\\n4WTIog7z67RRmRT1qnezd0j9T0Lso+ud6fNfWVksoLHkdwGwqbLbxUBY/YPvvdyJ\\ntPKABCrXAgMBAAECggEAVGOitOYM3S8UPmK/ReNg2WUkkfbU4d3ui1uAkYevLKkm\\npm3YbPmTQbJSAksWLzLRUxhcom2yL0DVYf4qEKpvyA4jpGf3Va/n7v8wC9JUYPPz\\nnlXjS2qfVs1yv9NsdwDT3SggOZ2Tb5eyIFhSL1FvLTQvkNxx1chWmGdDhtIW/lI4\\nYUAyUepeM3DGQmMb6H+crbVSQj3o+iH9zEHmUMFtEW6m1Oj94vEWjZ7SCw8prqBC\\nGUjCf3muwINKIN/Mr2VHnaaRAPN1Kcat1eMf0qJNIhwyEl9a5z368P8gNdvFZPxk\\nYxqLXr1KnBJZJHboF5+nAlTyvLodigt+dlGy9TExkQKBgQDW/v7jkS2fA7ln4jJn\\nmzxLCG+rmcsvlW75LkA/vVoaCR0ru5EuHg2YEydXJtz+bnaHdsdnJ4mZbUTuOV92\\nA6DRV8wQQQOkBqQyypYzx3YnlJZwgM9FdJI48aLMtQFcn1aAziy7qTPFB+BX4MGy\\n5zouRimbAUDz1zUnsA0uvLFGCQKBgQDQxpHFVL3RiaT1g3tKjj+gma3rVdkoy9Rd\\nOaMthPIH4HszmmOa/5IItypu9VvwvNiu+OTsaRkJ1Qz3AE0NrWdI+x/4+CRu306v\\nTPsQwQGSuFykCo/ebsUatNw584aUPGP+Hodlr5FKRxs5Qp09VVb0PCvKuirfQc+t\\nCT7ll0kh3wKBgDXx7Yq0FrpbeN30B6mvbcV17G8mO7FI0Xt8e2qC3GTD/KnIenkT\\n2V1bEPfxLGo61UrQJuBfL0tr+2u6wZUe++8LFIzPg1ZYxEJqSp3bYm4z/jtkVp2a\\nzkWze6HZmOngoRfYo6jCn9bETyo9ntyA4DxUJoRaIC4OxaubpPMhLWnhAoGBAJVw\\nvaExgln9m819mwAICHVt67cbkUEJfe5pNmt70T9gKPAMICYvsBl6+u3HxVLx6mx8\\njmjG5fxKu2gGmCElMVxlHUK6ZGHUiF8kzEX20ahzPSTSxp6iTYZLVaRJs9hhzfV1\\nZtebr3Uqpsr66tCfSIm0lGgdkFiUpBIpHxN6kgejAoGAHDuxXJ996eDs2/8nWi3l\\nsIOlnmQtRWelbwYlwjY/oteacxcTSAZ48emWIztMYVs8ClwFDN5G+B4nvicHJLFs\\nM9pNMiY13E2YV6n+gIHNoWFdLI04Nce7PD7gW8NdzVhDO+yNgEx2YHsIKkeqs+eh\\n/DcyzhnaGG4EA8Nk7BA4+cc=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@vertex-media-546441.iam.gserviceaccount.com\",\n  \"client_id\": \"149001278227890789148\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40vertex-media-546441.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit43 = 3
  region44 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  timeout_ms48 = 5000
  retry_limit49 = 3

  v = "my-db-pwd-goes-here"
  retry_limit50 = 3
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"
  # defaults for local runs
  metrics_enabled55 = false
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  # defaults for local runs
  metrics_enabled59 = false

  pgurl_a = "postgresql://app_ro:3%5Dgp2%7B%2AT%7D%29N%264v.%24a%2ACP@orders-prod-db.ygkw0"
  pgurl_b = "ovqr7aw.eu-central-1.rds.amazonaws.com:5432/orders"
  pgurl = "${local.pgurl_a}${local.pgurl_b}"
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  metrics_enabled63 = false
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3
  region67 = "eu-west-1"
  retry_limit68 = 3

  app_secret = "W2beE2Uszo4yIO1QR7D0k011RAftMwWUyip4"
  retry_limit69 = 3
  retry_limit70 = 3
  # defaults for local runs
}
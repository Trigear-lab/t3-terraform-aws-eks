terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  retry_limit4 = 3
  metrics_enabled5 = false
  metrics_enabled6 = false
  region7 = "eu-west-1"
  metrics_enabled8 = false
  metrics_enabled9 = false
  region10 = "eu-west-1"

  github_pat = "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"
  retry_limit11 = 3
  retry_limit12 = 3
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  retry_limit17 = 3
  metrics_enabled18 = false
  region19 = "eu-west-1"
  timeout_ms20 = 5000

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"onyx-analytics-743451\",\n  \"private_key_id\": \"0f32a5711ddf11c9f06c6e004d8f344447bd4ffb\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDIXPlihUcIIdyl\\nI6gcM1GctoqzSEtfmpavB487kX6h4vfLDOr7bqiI96058ZP5zt4J/RIHuTNaKEfc\\nsIHBJZ2lY1BLsv4PAEgQVlGCJEI8pl6ZElgq0fkDoS4LgugYigCOAUObq/c0c5rv\\nxH+wc3QRGAWP+DtEv8fMkfsrp4udMF+49wMhr37kgLYL5VRx/wsZVF/4HnMkzEuL\\nWOXPHVN7mbbmiFv8WD8kIcaop+6+WiaY//sU9ZNKhvkdbjFwEf/NWBMZio3QXEf/\\n52cCIQdTPqb99SfJnb+ZjhoVJeH38i3Rgh31eQLlaPTwEGhqAoZydzd9mQB0SpFO\\nOLfBCZLFAgMBAAECggEASon0KQfGFitqx3DNcLhSy0dJsErb55Q+LJ1WVuXYw2cJ\\noluK68EOJ+5kXmMWFuAz0Gl6lK78gLTtjxeHHhDdZhLdY1wSkggbxyAlsJHGpoOK\\nO84MSNnWltgWpiesKrzkWe/0c+x0yemcIUjr6/v3mQhjwVyqx/fE38ELPQFWukIE\\nMJW5TFiWB80iGTEQ5FIkhULNeOrqaZ/OGG6Z1CFwOieL1cIrF6Y7jmC8e4Oggwrl\\n93s2lZR5qshKOJ0bqvmxm6Ndt6fWCH1KKV9QcAwpR0geJwpo3wBTSKmmN3JOGVEx\\nUtnxoUrME9m6oARBGK2WQbAHEugRR5v6qaEmg9PC3QKBgQD9u9luFWQ/b9iBMreI\\nnwfXtkzsE0YV0G/4oAB0RrFPHPQ8++uQikyQAl+cCq0sJHhtJ8X8lzxCD5jIuu1z\\nLs7KCI+deychCZxJQHT74NS8NdVybOQZm/CIaNq1jI66Y0AgNhjSYdC0lACpdN2H\\nHeY+d5lY1Bsyw8RL9pFuQzdcGwKBgQDKJxhq3m5l2ZzWBQZrnoSS+XLL+y9f2rdR\\n1dg/GrRxMh5Ms0m9ztSevChX3pBSVArEye2wqCy4UPhny09r/Jlws5r4RQx6VBOJ\\nX0MbiVNV4hpYjxYziHUXF4hy9aNED41++ZKDWaasr1z966pQ7w1vVLunIN08X4vC\\nbslxJm/6nwKBgBjw4ByMCcCak+OPQq8xQqoXh1QlSNxYEsmToLfNQxyNsgxUjwE0\\nNvZo5VEHU6JlK1k/cZy0mP29Xr1Mco7B6R2+3a8TLfN3aF9i8JzZqs+dUw/eWEWU\\nKH6gH+98k4MKwoDoEGSNrOAzNCV0EVp4u+skAnTS1KGW0LLO19jIzqZFAoGBAMIj\\nl6ySn11LBvb27nqOSu3HiHrjaVTZ/LIn97xqzh3jrvukN06FAubK9sekY9/c/FaP\\nQqkkaYY9pMIxm72uYkG9CzghP+F/Ox/zj8QzNwhE0153VC/7fc/GdvFIfBpSAWaP\\nEij5ATvYUis9l1yQp8tiibDwu+dOLy90LBtxeZsrAoGBAO8yCH+WH7xBKdE5hXcu\\nfKGfdCmg+OI7lMXPvv/KDLg0pm5T3NUiCFvs/nv4raHHW/x6Xciudz7eJeMdmE4h\\nfWk0SfPjP/gZx0+Z9l/TNJUgO4GLlmIT4IEOIizm4A7NEBs5/glZJa33EjdKFVtT\\n+ailhuHN0ievDFCdFi7OQGyw\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"storage-sync-g29x@onyx-analytics-743451.iam.gserviceaccount.com\",\n  \"client_id\": \"164277760885614136715\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/storage-sync-g29x%40onyx-analytics-743451.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  retry_limit25 = 3
  # defaults for local runs
  timeout_ms27 = 5000
  retry_limit28 = 3

  huggingface_token = "${var.APP_HF_TOKEN_PRIMARY}"
  retry_limit29 = 3
  metrics_enabled30 = false
  metrics_enabled31 = false
  # defaults for local runs
  metrics_enabled33 = false
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  # defaults for local runs
  metrics_enabled38 = false

  mongo_url_a = "mongodb+srv://api_user:0WOHdkBxA7fxU0MuP@app-"
  mongo_url_b = "prod.bbbr4.mongodb.net/content?retryWrites=true&w=majority"
  mongo_url = "${local.mongo_url_a}${local.mongo_url_b}"
  # defaults for local runs
  metrics_enabled40 = false
  region41 = "eu-west-1"
  # defaults for local runs
  timeout_ms43 = 5000
  region44 = "eu-west-1"
  timeout_ms45 = 5000

  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  metrics_enabled49 = false
  timeout_ms50 = 5000
  # defaults for local runs
  timeout_ms52 = 5000

  default_value = "3db997c1758c5e1aa9f3bf9a6d38dda795aec72e"
  metrics_enabled53 = false
  metrics_enabled54 = false
  metrics_enabled55 = false
  retry_limit56 = 3
  # defaults for local runs
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  retry_limit60 = 3
  retry_limit61 = 3
  retry_limit62 = 3

  x_api_key = "4RzqHhWGRoZwAjySX952LUYjDa24zwvDkvVYS2lPjiMO9d"
  retry_limit63 = 3
  metrics_enabled64 = false
  timeout_ms65 = 5000
  metrics_enabled66 = false
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  retry_limit69 = 3
  timeout_ms70 = 5000
  region71 = "eu-west-1"
  metrics_enabled72 = false

  sas_token = "sv=2025-01-05&ss=b&srt=sco&sp=rwl&se=2025-11-16T00%3A51%3A35Z&st=2025-11-15T16%3A50%3A37Z&spr=https&sig=%2FKuOlGgmME0W50UnAWWHduF%2F2aC0Vm9Md3Knxdawe%2B4%3D"
  region73 = "eu-west-1"
  retry_limit74 = 3
  timeout_ms75 = 5000
}
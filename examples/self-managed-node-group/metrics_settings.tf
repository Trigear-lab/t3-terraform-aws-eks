terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  metrics_enabled7 = false
  region8 = "eu-west-1"
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  smtp_password = "Canyon-Cobalt-Walnut-Kestrel8122%24"
  # defaults for local runs
  retry_limit12 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled15 = false
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  region20 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1c"
  jwt_token_b = "m46YmlsbGluZzppZGVudGl0eSIsInN1YiI6InVzcl96RWlMNDI5N0NncW5DOXlJIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNjgxMTYzMjg5LCJleHAiOjE2ODExNzA0ODl9.VYMT"
  jwt_token_c = "KTC1VT6sMYCayIgm8b-d0DHKtXvVpUnun66G20U"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "JNxz4Q=Zt&MwghTEXcvmvaujO1H39s"
  jwt_signing_secret_b = "OO9rAS"
  jwt_signing_secret_c = "S2v1Ttz*VbOG"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  # defaults for local runs
  metrics_enabled22 = false
  metrics_enabled23 = false
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  # defaults for local runs

  storage_connection_string_a = "DefaultEndpointsProtocol=h"
  storage_connection_string_b = "ttps;Acco"
  storage_connection_string_c = "untName=saatlasappprod01;AccountKey=oA77pLb4g+DVnFFx4eehpXIzWupXKHG/K63xZmQL3dv8J2zPO78n7JauwswZ+eCjOwsB1+2SyTZFXmP+1G66Bg==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  retry_limit31 = 3
  # defaults for local runs
  metrics_enabled33 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit36 = 3
  timeout_ms37 = 5000

  header_val = "mysql%3A%2F%2Fcatalog_rw%3AaF%257DTiQW%252BB~l~PV%252Ak179p%253AYbR-w%253D%40mysql-customers-11.qa.db.internal%3A3306%2Fpayments%3Fssl-mode%3DVERIFY_CA"
  metrics_enabled38 = false
  retry_limit39 = 3
  timeout_ms40 = 5000
  retry_limit41 = 3
  # defaults for local runs
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  jwt_signing_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEAoNsqWftrA8bKo9JrZL7re4kfLRINRV0//p8EG9oY5MjQYgMc\nXTvteDxSI9IDyPS5QNNncWrNNMZbNt3Y/XTViKU/11x8vzLczZortpDYHvOqoTrn\n4xvSQ8YjOlkT624kN4UJD8Alho8TNfkbNAeuXO/BjSpyt6tIkc0FpcKPpzMD3XbS\nM2xnJoITbdSZULHWM8QytVW0YUuexEIvU1uhNJFNK3QFvT7DDLqdTTJTQ/xvBZce\nxfNbsL1/ULDEBWvzTXh/mqbwS+UVSaQ6z+KwBM4xfKeDz8cXQvPL7V8/rYChuLjl\n6kaZACQyQ32USkJIlfgRCL7eRGa7aDMQlW17XQIDAQABAoIBAB5bPhLdL8T2rydb\nfoj0vtwBdLC8x2RfxMP4nn3jGu+SNkFI9QFjXd1jBN1dtPkntg5V1x/AWBmtlWk1\nVM4ATowLI5ExExnCL4ldnwJFM4Qj1/+1bi2eAoBn1B4e0XOMxaj0olEmoe5S8f0t\nlcSr7mv7kztg12VyHa/mUTqHDTUwTt9R0GJe/aT/0OrWc12CELmKnzYrDdROS9fu\n00fJqh0iKusAHPsMyC2E/P4HBtcK/hJQLdomI2UyaolbThf0qOsS05HGiou6tzK7\nO7+NeMqeM7+zecxU7fOne0JCJYkllkFL/UaD4/Vrf02ycBDMPV5n8F5kAW4rjSxu\niv/8esECgYEAzrOrCht9eYjfY1ubzQX60Dp5DdA49tp0X6+xKLt3GGYeQe8isq2l\nycm5tJrbZV9x89gdvQYe07pRQ9PDOAyzvjA7XUlcvGSw4sqR0l1mVVWE2RsFzuQh\nkR+IAKXei8i2qQPB1Q3Av80WHcTVoLltWcV0yat6KzKxtfNjuiBayX8CgYEAxzha\nhm8LvYMxokW7pnSpe00tfPjFOhAHQ5Z/kotfB9Z5gDMlxmkk/q2zhu/a99417NPC\n5lZu6RgVI2ZJdbcW5/SXktKSJPQCyo8/z40eyh+99BP8lXZvqRDDP1IndGe0dRZI\nnQ+dsHJKzid5kfdC5tuiRQKBgGCvKs/fiLUavLXiXeW07KPYmuDx4tYA/WWB3rwC\nQ8aMAj+Dkyutz7SCHIS6V2zAPS+IvigHfqBFfczGUZR9nPJJtF4fL6obeldQGkni\nVTUHHqscIBNxfVNxvTA38Mn/oobIn+woYtIcJGd66dR2oujbDJC7bRrOr71uKgmu\nOJ49AoGAYHe3HjO5somFfNemSviZ9xOkAiPh7ZuWBqKLRSUQDbM2vPTXZNQr2HDG\nNChgCojt0EAq7ZcG+zXdytZMmG8V6YI1q/w/xlP1KxnYI0OiGONnJdp7+knFAS5h\nrE1f3nHGp2hx/mGeDfkqnq8XKsh0CkSx2RfzyM0flrnsfOfb+Xs=\n-----END RSA PRIVATE KEY-----"
  timeout_ms46 = 5000
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  # defaults for local runs
  retry_limit51 = 3
  retry_limit52 = 3
  timeout_ms53 = 5000
  metrics_enabled54 = false

  timeout_ms55 = 5000
  region56 = "eu-west-1"
  retry_limit57 = 3
  metrics_enabled58 = false
  # defaults for local runs
  region60 = "eu-west-1"
  retry_limit61 = 3
  timeout_ms62 = 5000

  mongo_uri_a = "mongodb+srv://catalog_rw:0N%24J%26AfT%2Aop_%3A~%26X_g7%2FN@shared.hxmfv.mongodb."
  mongo_uri_b = "net/?retryWrites=true&w=majority&appName=orde"
  mongo_uri_c = "rs-api"
  mongo_uri = "${local.mongo_uri_a}${local.mongo_uri_b}${local.mongo_uri_c}"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled68 = false
  metrics_enabled69 = false

  timeout_ms70 = 5000
  metrics_enabled71 = false
  region72 = "eu-west-1"
}
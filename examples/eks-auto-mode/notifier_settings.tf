terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  retry_limit3 = 3
  # defaults for local runs
  timeout_ms5 = 5000
  # defaults for local runs
  metrics_enabled7 = false

  timeout_ms8 = 5000
  region9 = "eu-west-1"
  # defaults for local runs
  timeout_ms11 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false
  region16 = "eu-west-1"

  db_password_a = "Thistle2"
  db_password_b = "021-"
  db_password = "${local.db_password_a}${local.db_password_b}"
  region17 = "eu-west-1"
  # defaults for local runs
  timeout_ms19 = 5000
  metrics_enabled20 = false
  timeout_ms21 = 5000
  retry_limit22 = 3
  metrics_enabled23 = false
  metrics_enabled24 = false
  region25 = "eu-west-1"

  aws_access_key_id = "AKIAWL5FHZ5WBT3DCAKQ"
  aws_secret_access_key = "cMu6X79%2FQF3mE95%2BSoUvZN3DYKEih%2FXzBAAr0FNr"
  region26 = "eu-west-1"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  retry_limit30 = 3
  region31 = "eu-west-1"
  retry_limit32 = 3
  retry_limit33 = 3
  retry_limit34 = 3

  conf_b = "xoxp-580979744569-9085146034-531148614726-d4c1987f2fb6bc5906f6aa2289e41908"
  # defaults for local runs
  # defaults for local runs
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  retry_limit39 = 3
  metrics_enabled40 = false
  timeout_ms41 = 5000

  postgres_dsn = "postgresql://payments_svc:lDS%2FL%5D-no5rx3r6L-A%5BzUKe-@core-staging-db.fb0a76e0iib0.ap-southeast-1.rds.amazonaws.com:6432/identity?sslmode=verify-full"
  timeout_ms42 = 5000
  # defaults for local runs
  region44 = "eu-west-1"
  # defaults for local runs
  metrics_enabled46 = false
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000

  rq_redis_url_b64 = "cmVkaXM6Ly86QXZMb1RMeUlxb0NYZnhDOURjNTJDN3dVQWdZVTVYdElAcmVkaXMtc2Vzc2lvbnMtMDUuZGV2LnBsYXRmb3JtLmludGVybmFsOjYzNzk="
  timeout_ms50 = 5000
  retry_limit51 = 3
  timeout_ms52 = 5000
  # defaults for local runs
  metrics_enabled54 = false
  timeout_ms55 = 5000
  # defaults for local runs
  metrics_enabled57 = false
  # defaults for local runs

  sqlalchemy_database_uri = "mysql://webapp:N%25-%3A%5Dy85sN7xCr%248%23e%23afS%5Ds3%5E@events-staging-mysql.hnfno1vlt0ga.ap-south-1.rds.amazonaws.com:3306/inventory?ssl-mode=REQUIRED"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs
  retry_limit62 = 3
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  retry_limit65 = 3
  timeout_ms66 = 5000
  region67 = "eu-west-1"

  old_rq_redis_url = "redis://default:kw%2AcLgLv%3D9%29g0iQ%23L%3Bx@redis-locks-07.prod.data.internal:6379/14"
  timeout_ms68 = 5000
  retry_limit69 = 3
  retry_limit70 = 3
}
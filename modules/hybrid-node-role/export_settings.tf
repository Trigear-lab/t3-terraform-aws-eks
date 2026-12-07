terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  timeout_ms3 = 5000
  retry_limit4 = 3
  retry_limit5 = 3
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  retry_limit8 = 3
  # defaults for local runs

  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  retry_limit13 = 3
  timeout_ms14 = 5000
  timeout_ms15 = 5000
  retry_limit16 = 3
  timeout_ms17 = 5000
  # defaults for local runs
  metrics_enabled19 = false

  jwt_signing_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAwmshQ/6O77pCC08Kz2MlMM26cOGcotRWT1o+Puv3av/R3KdI\nV+7rs1qiJcFVh16Qq71ZZKkBgiJZcEIkMahRbRBaicsY/FCBhHR7oMJlfsowXBam\nlc3uWEfutuFazajAWKsmUyTIn1nFn0cjxK9OKmGN1WmX33x70cDPU8bEdaZ9iHau\nWRIp+zSd7V0kQ5oVR3Na/6rEz7Rec/lLgK2Iz0K3184cTco4hi7j52su4ab9joxS\nmkuTF2PEKpE5CxG6y/RNRiagSKZK4sr/fQkkNwYl6QFLlKZ4qMezR1TY33AYr8ts\nw5T8o8X5EYf9Ism12PBmilA1EWpq6UjL+MZAEQIDAQABAoIBAFPbuaGGb0jf4hTW\npycE8Mm4My71YYaqaAAaQLcLONEiPvcaAI5NM8VM1pvKZIXbODObnK9aZpgnEMTn\nAo2YuGZ+o07EF6bdYsArLhgNQZIKzAksi/YZuTDC9ihT08LZgv279O/v8ckqA5/M\nI5V2uBR3t6HRxfxTyWST8dmE5sCHqfkCCcBt9JnI8aYKiaZUE+jTizNt0/Ejgk3R\ncUK/hwLVsmRO+VPPjvZle9aC7wiElsfsuYGOokklsrj77blEXj88tk7jF+LnvreX\nOIBTLspgKeMj/HYymGveXNPx7qK5T70vrE1GcFwx/9ugKX2QJzGxfo5d9fPWtASG\nF07a2UECgYEA+aZeSVePvS48cyh/y8XjJiEJR0ll7p2l8pkq1LPAJht+VQM1gXZ6\ni68nTJJM5r00pNHdgrhWedgYAd9qbXWUA8xhPx4Qbia9gH9j/7a/kfLA3DA0F7rC\n6Yz4LO4u1zisiykNEkE9GQt6rk7SEB0RW+9zryvPyiEm6KsspxVObm0CgYEAx10d\nQoiqoAZV2WrhemO5z9f+KdGAJGn+BD1y3DEU2sQGjrd1hkbEQeMNXeqXsWqUxDYK\nRDc6psd2+ekRN48YuYmi3xq1BBvmPXruTC00Y04rYorHe45nuCEAdUP33nimenMU\nMVAls/jGfeUpAGxUb8ZqWR0cgdD1qcVRUtAawbUCgYBZztesWquCytdENhWDILUO\nSmQkGOtqY5wHIcKeses1yj4wJu9gm1aKWYAxs4+mkfoWMMkW9Wlme65nPg/zQJD2\nrNdu9UnD1nvlde5rVzqjLkji7RRQVQc5LVU6FJUVJ3YquaHSJ1XrZI3FluVKlqpg\nAEwFgCVH+ZUdrjZqBOgqIQKBgQCTPGiMp8RjtOoYTUBDFH25S4qxNcFOo1zvorY+\nep0tSBKTulg4l/D/vAE2ODhZ1h4SntqMMMHHRI7Q2NlXT/5xoH3CCcZgR36OL0jo\nx4XmRWfzOg1DahOdv/nHoS/hhPdmfbEPDmMZ/IQTnHfgkSD2//Gw6LgSA9I61LhP\n0dPA9QKBgC2AfFHD8dz/iDFapQJC4/oRlW6udZZCF+5fxAhe66cSCPRMyrNsOe64\nXsz/gbWfUlif4yhhX2Ti9+wu+t080uLLssQBrxIWL2lgwHL7R1NHxfJdgDEJMzd7\n9/T283Mu6wvYdMoXHKeatUxsGyuJPv0q1259czicgoF8OxA9RJX8\n-----END RSA PRIVATE KEY-----"
  retry_limit20 = 3
  region21 = "eu-west-1"
  retry_limit22 = 3
  region23 = "eu-west-1"
  metrics_enabled24 = false
  timeout_ms25 = 5000
  metrics_enabled26 = false

  redis_uri = "rediss://cache_rw:bMUJDHqAjE4hbhasxcEFl@redis-jobs-04.staging.svc.internal:6379/14"
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  metrics_enabled30 = false
  retry_limit31 = 3
  metrics_enabled32 = false
  # defaults for local runs
  timeout_ms34 = 5000

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIDhXkSJf28Loh6cma7w47nV+kiJhLruEWdcd7"
  ec_private_key_b = "Unrj0HOoAoGCCqGSM49\nAwEHoUQDQgAEv5umj+j1g7USAi+JG0cOBii"
  ec_private_key_c = "pOdcyP5xdaPuIj2Qxoigj61KpsJ4i\niSZyQYHS4YYtt6QIxOYC48X4q7jx3K9LVw==\n-----END EC PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}${local.ec_private_key_c}"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled41 = false
  # defaults for local runs
  timeout_ms43 = 5000

  app_secret = "Ce72Q~0x0xNyOXLSpA-yUq1drPpoMXNnqIsA.XM4"
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  # defaults for local runs
}
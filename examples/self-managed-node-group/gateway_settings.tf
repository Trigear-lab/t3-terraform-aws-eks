terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  retry_limit5 = 3
  region6 = "eu-west-1"
  # defaults for local runs
  metrics_enabled8 = false

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBsYXRmb3JtLmludGVybmFsL29hdXRoMiIsInN1YiI6IjM0MTAyNzhjLWQxZDQtNGRhZC1hNmJhLTNmNWE3MzhiZjE4YiIsImF1ZCI6ImJpbGxpbmctc2VydmljZSIsImlhdCI6MTcxMDQ2NTk3OCwiZXhwIjoxNzEwNDk0Nzc4f"
  jwt_token_b = "Q.WBLHNNDHYwttTsFijvch9ZngOIvqez4ay5dm7z"
  jwt_token_c = "f7jM8"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "VS8CiL!yw*ceTvlx##I"
  jwt_signing_secret_b = "43MD#.B+2=!hoWEW~9f4y4$tw303^D=h^y"
  jwt_signing_secret_c = "y91wUSUrfa"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  timeout_ms9 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false
  retry_limit15 = 3

  x_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5"
  x_b = "vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gt"
  x_c = "ZW\nQyNTUxOQAAACAQcPx7dwxsa5098j93P8f9hekhZQ06y+gnwQ15HaEBWwAAAJg1whHINcIR\nyAAAAAtzc2gtZWQyNTUxOQAAACAQcPx7dwxsa5098j93P8f9hekhZQ06y+gnwQ15HaEBWw\nAAAEAuRWHSrejThEcOR42mp3WAa4y09JFFRp7D6nvdb4ZNFRBw/Ht3DGxrnT3yP3c/x/2F\n6SFlDTrL6CfBDXkdoQFbAAAADmRldkBhcGktYzE5YTBiAQIDBAUGBw==\n-----END OPENSSH PRIVATE KEY-----"
  x = "${local.x_a}${local.x_b}${local.x_c}"
  retry_limit16 = 3
  region17 = "eu-west-1"
  # defaults for local runs
  retry_limit19 = 3
  timeout_ms20 = 5000
  # defaults for local runs
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  retry_limit25 = 3

  metrics_enabled26 = false
  timeout_ms27 = 5000
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false

  node = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC2zz6BHk91N/0V\nzsckIlTop0iPW8RltPXMpKRKHJ1g3+BOV51kdArujrRN4uOfD6K0hcMc2arD+IOq\nLEMIBx1iL+PmbrXyFc57NUsyiUmUUDPIHFnnw3LLLH6W1toI2mDZ1Xnf5n4FfO5n\n7kkX/TETWhmaVTtXxYBvGM2LqghBjLY8glw0k2sNlCu0k+mRtxYXRtVJ8Veeaes4\nP0mhPOy2dJQzmAQziiQyq4rQIBUWkvzzNpEgYL3hExGyvJd4BWrMlfhgKhcezRpI\nkBe8dLftjWe5IZKN62BmRKjvzJlfXXgZpR+TiuOUS31a+d9uGS+W3YwXt3oegDmH\n/qpa17YfAgMBAAECggEAHbrCbXkibuu2Cu/fzu6OZG+gC0BfRjMRrkAwP6U7qt99\nuP/ips2AYZ9vjyMQ5XNDgJwoSO7VKJ2nu+sK06lki+1B4N2sVTxaogreuc892hLY\n+PgzXs+YQZZw19MFDl+FVKe09Ealw/q3Qsurs20HqCAE/eZSikmiQ28DLm1ufko/\nhwcYCNCsQ7zLnE2moRcfSrmcIDNMymelhabVigTtrecQjoabs8zC2cFBEhbjlUbs\n3lqHvLcOd7BNLjlKNSRpIN7Epg9ntwqqaZ/46Fa/0sx4B70cRl5Jk/Mits6pgV2u\n/CmWJUKzL9bsSYuj19ie1opKtmhkt3cVq/LrYdOLYQKBgQDgog9fhZRvu3bnDJvy\nJZks/LYuTmor8vkEKeO4xIgd+Oa0B3FwYn/md+/YjZPJF870SiW0QyfRv49e8/Ye\nWGAO1MrcLJmWWRM60U6VuOv2Ystz9KLQNc9/aybnEY9rBDz21+vId5zmL/VCQqLs\n5JvlVRIxfMDqD2YplBMlPlz2SQKBgQDQVh9r8bSLF3szPVb3HcVp2h9/+rmiw/p8\n9Gh1sxffDcLyoRkGYT32qtRqpkctMrtV1BNDNJYW9r3BrDiOM8624AQ9ePrFUDak\ntQZb6VApgmRN4kCAEBW7KyNcpriJrW/z+ka2NL7aT3w6Buc5KrKAOZm/X9k7Xpx2\nAsxDO1ipJwKBgF+2LX6x1/FTmvIPeVLPmliExMsuNibLvDZ98r2DX8wFhacnlLoh\n/gUhDVzj1hhUwKVuAmqwQoMob9oxcKi1Vxh6qoTtq/NXuM3S6Pz6ce/lYHLjxYuZ\nofPUoBrMbKNYhvFWRux/qqaZwJKe+fSd457vhHT5hukz7n/Ay/eOfuWhAoGAAsJh\nQCi/X2g8NX2GfVdjmfdNm4BSnRlDZAxIpeZtVoL0JgqELlVzYKT6kz8Iiky1tnlM\nmANGSZ+S+9GwHhIJltp4s+e6Soq5bo0HPIhmi2YyteVdPVT5NLVpjnyWzRwC85RJ\nA3jHXlTXLF2TCmrKWnBo3OQEGIk0QUvgMLPEhNkCgYEAixlR70wYxelnS+r1GXrp\nS+NktwQG0+982tO4zQOY8LeBeibec+1j15C94TQl9PlaNMBYr/7+2nQGpIM8dSaf\n+tA3x2XeagRO/YDLxH4QdRAH/tu1u1bSOwCs05uosiwRzpUlfJFIOR9xatCxtF8L\nd0zmfvc1r2DkcVOnIYpAPjY=\n-----END PRIVATE KEY-----"
  metrics_enabled34 = false
  retry_limit35 = 3
  metrics_enabled36 = false
  metrics_enabled37 = false
  retry_limit38 = 3
  metrics_enabled39 = false
  metrics_enabled40 = false
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  metrics_enabled43 = false

  anthropic_api_key = "sk-ant-api03-N-Bbnip8m8PmTOg8duGHIaTGAttPiELcL5QXRfC8ays2juH7f1DSMhFVgF_psL1ZuMga4Q4U0gpgnqERUWzKLxjCSMKTqAA"
  # defaults for local runs
  metrics_enabled45 = false
  retry_limit46 = 3
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"

  val = "https://hooks.slack.com/services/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"
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3

  raw = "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"
  metrics_enabled59 = false
  # defaults for local runs
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  # defaults for local runs

  redis_url_a = "redis://:qTikZ6xM"
  redis_url_b = "qtZhOWRe4aM1XLS9ecY8xt4@redis-celery-06.dev.platf"
  redis_url_c = "orm.internal:6379"
  redis_url = "${local.redis_url_a}${local.redis_url_b}${local.redis_url_c}"
  region66 = "eu-west-1"
  region67 = "eu-west-1"
  region68 = "eu-west-1"
}
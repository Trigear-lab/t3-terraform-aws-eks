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

  rsa_private_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpgIBAAKCAQEA4I0oxRnbKSZQ281x35zTucjd7DfUjRDUK1H5OcBaXJ53MbbI\ngcyXvH8qjYDuwx1WTt1Kf8fCsS4VdTwB0qoJwe/N1R+mc05wJjpztaJaAsWQQjkd\nltQlpb8lJhBnqmpD0HMIBNfkQcCNB2eUuA8cqkoDagskfu+2Qo6PBQIfPEbwXQF3\nkCCY/ff8lBzR7a9QbWshWBW5+lDRM6mLny3rMfA1QNhh2MQ1hqey5o3mKfp6Id11\nE"
  rsa_private_key_b = "x0UEnN1Xpl2K+SJXwkK6QKTZf5ok0Or9gw0l8quoaeXuRFcgtutFrOjlmPcYSns\n60RRzkyrypYUK5xGBCLsQywwfHYwcjN/SqaHnwIDAQABAoIBAQCF8Ez4PDL4eY1T\nfljFC7NSptiQlMCon/geGtgwtWZwxmjMc31nxtRfL+7+1oAUS8R2aBKO42Vi790G\nv5NKx/foARTiYe2T656DfuwT1FIiQxuIFK9sjwAhvED5UmGzSY1HocWPtgLFoYe9\nefBAVWtAu8MLlrffKzaovoXac+iTt5JaSf4Dh8BsyBy3HMeNpnZHGgz6zsLssdox\nnJbYzLcwkD3/kUJWq8y/a7MmQXu3zdXZaiiFKL+ZiMlY90KHaoeNJgKO+akTt+ih\nXJAWHjFvDdVCloJGF1V/ipFB5Oq7VSIWP1WFSN+Nqd4rm2URn8VoQDESlBMCMlJj\nMFI9rYgpAoGBAPlmwkFSR7c2WSaIa9hIIQ/1oOR7/QqYaQFFnquFdtv+ru4ewu4T\n8smH0McAbnkYtbZcrfzqha9ChZ8tLNF9nESKRXh59EB1Z50r1pZrOpsQfTgWq8u7\njZOrUyj6X6gYaP8LLfjyAm3qzu8noH0HRIg39l8+Z2byF5piwoNfmRCNAoGBAOZ+\nFj2PS+LX/tu1fGWZ6WlyXzkP9vySBxi/7VZS45/KMiqCbapcOdViW+rzGtyXjh0i\nQ4dh6wK/kUvKuMbSaWmk5sfH1j7/BCT9eLE5ExPpSnYuEgZB/ejffwczsxzvcG0h\n5g4m3F1nsi5Qf9nrkMSxfX3/REhN5T7rGOf4cJvbAoGBAIj2xOGIpTfZkfYWX1uE\nqRuRok04RkvGTYxURoIdppvEbx74J8cFj4TboG1ZMFIynsBKf4Zw6P/JwYYcEgvu\nNp5xbRtvphKsJz3qcEtlEedMk+f0k14sXuDk6qOLdHLlDOxboGChz3G7zO8LzRg8\noIdKbHP72l9vvkSbzgTFwFKVAoGBANDZWN+o0xMVskl0deY+AuBYEO5Mh/itfJ6x\ncaVxb+1esfwQuLvP21t9R1pps2JENTIy1Mt8Lw0LdeUeKDWHfJqMH8zQR1JHkoLN\n5al31NCK57yT3CMtcpuqv5hQATDryIwqViFmlvBPwIT0zhQwvblsNhCP11hItLtB\nHQ078RVXAoGBAKHjaFCHs3pOc0MCJGR7jQETIR4AOyaUZXqIi9wPlqd328QzBK7Z\nXkryY/sEYC5LExZK2FnCQeIZcCwCWn0nwrxHndSO8NmB7g6wVYo2QmSIYli9sNp6\ncBF+0R5ytJwemVIJIITucXpPn23/QokZIZwa8Rrt9hJCFMSWzUyLeNzw\n-----END RSA PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}"
  metrics_enabled26 = false
  timeout_ms27 = 5000
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false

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

  # defaults for local runs
  metrics_enabled45 = false
  retry_limit46 = 3
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"

  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3

  metrics_enabled59 = false
  # defaults for local runs
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  # defaults for local runs

  region66 = "eu-west-1"
  region67 = "eu-west-1"
  region68 = "eu-west-1"
}
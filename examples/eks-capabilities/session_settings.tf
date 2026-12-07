terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  # defaults for local runs
  timeout_ms7 = 5000

  timeout_ms8 = 5000
  timeout_ms9 = 5000
  region10 = "eu-west-1"
  metrics_enabled11 = false
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false

  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"basalt-infra-732866\",\n  \"private_key_id\": \"185f43ec36ae9ab07bfde69a5682ccc9e8714bdf\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCzwN1uas6+778D\\naEG1Jp3SicAlyE1WSyFurEZuNzPzcwxBbvHmwu0LmfCRSMznhwQQ+6IbYT+dNZaO\\n5L/3grJi1Kcl8A0typPK0CTu2zJ1IioW7HPtYTWQOo5gP1NP3f5HXEgfwMLAwt1U\\n9wk/c6/NhyUauGQl/yt6h8Y1t3xsWojjYafBHl/k/RnKuBjZeOYmlNrkynmLmUcb\\n9tsu/yLXZ2ii2eU++ok/g+eWD1WwMmyBG+rg70nXEf8HIWawmWdozx0qE7YyxNSu\\n82d1dE2nM8MMhlWIGZbrm2zB6kAFqnj5QnTUIdtDsGd1PHf1vg2ax1CgK1fewa/9\\nj6ojQH+rAgMBAAECggEAcbGPXQOZeRNTEeijhtzB/iS6sCsdH3Ot1b6JXbT02wrt\\nuYVe48JvBGN90abmU5sGa2d9hSvhfKIkdIUjFn5ILlKq1kgbTddP23wDoEBsjcHq\\nNU2hlYdixbMD0sS7AU08RA6OX+cgR6P5MoB+DPAzRiAwy9HNJmtbKMkwCVHhFPau\\n0mBJvEB1Zhydj1Bkz/KIZhlZcJRBD4n+G+OsULXkgNt/sIwguOjuwXdT1OaN2EZV\\np18bV5IcjfCZQMTj+fUCjA6ivbQeknVVJtYN80dpjR/ewXkkcPz03IVzTrWB0cwc\\nsqKTpDFtzKE23FJdGWi+37u75eKK7893Gl5+ErZiQQKBgQDif68BLibNhTV7dNGa\\nMrEUnSj+9m6L47QSiYKWNTmq6cp2XPXAkXoZJMukisDRa+kqi5ieKK57LURxK5+V\\n/RSTpYwA9QmQyl0bsCZTc5WWc2k+mecnrbrIKgFSlvSVV6GOsZP1XMSQ9eguqvEU\\nGZICz1mgJcaVjSiYeAQTUXdyIwKBgQDLKoPpUamsEwn5OCVD1LU9UDKf3ZM6lUZg\\nutuTxtgi+zl81VgeBrHrrhYs+5SoMUnKCfATfYyYnLpQtVocy2BJttqSx+IGvDMC\\nHa9hRVnU5G92PC0pZKziHU+ZJEKQkqCA8/d7ZdfbBxAP5ZWEDMCBz+I3i6u5+q1U\\noFBSwShA2QKBgHF9VO0ceOjl5ER15kiDOeOAU/hc9ks1zxayvDITfU+8UWw5bBIP\\nUsSigT9zHuZQUca1p8Un0TV7Gx4xo4b+Bn9spdgc76wTGdAz1SBffAak0YlCiGaD\\nUGHXWk5NwUPLYvIi3GZHE18nOC2aDa3qmhS6XMg35WcuEbdD+5bKbTVNAoGBAI7a\\nIRBwRC5i4LNkwAcWzC0Fc+MmiDw789VV7cjVmunV3ZEh7aiHKpk9ugf9CYTNy0WN\\ngUojEDXKldLkAS2X7udF9CAa/ZmgwPju6H8rpUNlL95h55tgV5NR6sMSVN+UydiC\\nMnSIoqM2LxwOYPgNg1qDUlueEKxfT3rekjvt5yDZAoGBANA92yB0+DM8ZSWGeyr3\\nwsnuMFAyGoqSMljd4tEIinO6p8GGVCCl5FPrr2g3XxgOfrSgUwcp7+7d+eqQDPgq\\nu5WDhsjBFivGLZLznFnWBMIJUPRZbU3xXmJtC5K5z/Hv8W9KQUPB3vzevdpvYpfl\\nW1ocm3onTEhMENCt8/4Z6mdo\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"cloud-run-sa@basalt-infra-732866.iam.gserviceaccount.com\",\n  \"client_id\": \"125362763160476807101\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40basalt-infra-732866.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms15 = 5000
  # defaults for local runs
  retry_limit17 = 3
  metrics_enabled18 = false
  timeout_ms19 = 5000
  retry_limit20 = 3
  timeout_ms21 = 5000
  # defaults for local runs
  metrics_enabled23 = false

  rsa_private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpgIBAAKCAQEAscyXrSqzVN2tkxc687c%2BATMG5%2F8frw0PzHVcO5XaNDyTZ2v7%0Afbp0rzr1e0D8Q0bRIhJrOTmA1S%2BCLTd6KiNrBnk7wjJsRdAhpYYRzp0Y%2B261v%2F0%2F%0A%2FuK9icXtX2c2hdGl5ad1kCn9FFtrtQwaUBXzZRxUTM1eVJ9Qp7ed0aU%2Fn1qJQEz8%0Azwo0X5jV6CFc8AsQ8fp5NKNIcitojetd69%2FG%2BJ3UVFNUHCS%2FjGhOu3uCYZXLn9gn%0AWPT1g%2BFCHrcsQdvUWfSLc5OHrvgwbCyTtZz2wOdMfYVVhjyCSiv%2FyfRzULM9BO13%0AqRvmnudlH90UWTCT1kgUqhk0AoIvyaH9O0OpnQIDAQABAoIBAQCntEr802IDknS%2B%0AYRMB%2Fr1FdFP3T%2FUasD9OowQ0T8xZqSmAS6ITnWOiRQJ3F3zaGFn6wVTRzSNv8jff%0AXoykYnP4zzFGozjtQLv73NG%2FCP8fafWU%2BdL7H%2FOXmFGlwzzyTCUm0SVarcBBC1o0%0Akw3erFW%2F8VCygKORPhRdnhwGOtAgBTrk8N86N2A%2BSCRsWjHhQtxQXfKft8oJ%2BYzf%0ACBmfW5s2jJm4Ityvm9hKVgHlwvaJT7UU7gYfKyqriCgml1hdAE48h9%2FKrzMt1tN4%0Au3KD3Sl7rF8VppicvGp4oFEq%2BBy4KbFfDNq5gYFQdl6QAEMW%2FqKz1HFl7nGa7Tqx%0A4Jvad0EhAoGBAN0rfDvb9c9z%2Bb8GSdD2XnP2%2Bc32OzWAWlFDwjkXCxNgZSJuHuRo%0APzRT%2FKwYM9wGoz0o8pGJ78C1OfDfkJRuRAblLY4TYu9G%2Bqku%2B0pIfta31wuVtDal%0AbCelwpPBwnfjEMgwu80wcrVszT3F%2BtwdlcNaNBwPhNGMXfTKQXgsvhtrAoGBAM3M%0Am7o%2BjpHScMt1WFUpuiP5ZymdDPUnJGLTM4tOdvboMw%2FFjV86Ac38bZKNyofsdtqD%0AV09RhDAsoiI9VKYe9lgFd2RmuIF9%2BxI5QSSWf8WeW9iaIqEI0JbaTcAjDxBVH%2BHk%0ARQo5unmC%2BagacYed5WJhrS2rT6x4M1CRu%2Fg0tVkXAoGBAM6PhoABdxpBnsciAF8B%0AOkXkLHqHtdTKA5BSUFsxgk6egNYfMwrvsdgVeK7iC807BcphK%2BtxgFHi8DJfGpEG%0AStKFyH4g7Q28pO7NyjQecRfoqxdOwfknllORJKELHa0KjOnrWfrRfNCkxSskdJ6P%0AowfIf1KVy95J0paFL5AleYfxAoGBALaAimFBdKEwY8KqD2mGlYGtfKTUl1cYHRZe%0AgUk6jhkrlYyY%2FmPCRzNqdakPgNnFAymIa%2Fb1LSqjiiyfAuBGeONaBaTNyzVaiTqB%0A95kAtdKEOqL9HVR9Qq1kbqrC7GrpclqaWfdVdl6nncpLmP5RMchrIm5riz5BYhBD%0ADNRxuZiFAoGBANtjeAWlJxOmbUnFPTSA1XbTMZNeZXAIFtqxKiSnyx1BzFEzocoi%0A5G%2BSfhJ6TBdtZSyAhWFf1dOE6OmU1eJLqLJDGAASiqvEs7dyWBdzYni1%2F6aAGnrA%0AFYjFXqq%2B%2BpnZTyyrhiVuWymSfO89AfbZrCqecwd80ryEN6lnwclN2vJD%0A-----END%20RSA%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms25 = 5000
  metrics_enabled26 = false
  metrics_enabled27 = false
  retry_limit28 = 3
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  metrics_enabled31 = false
  timeout_ms32 = 5000
  region33 = "eu-west-1"

  private_key_pem = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDBaprALNOXmuj8\nS7PuwLMMl5e9Kfy8NNpBDMAKKqQQnFX9aPVv2k4pYy6FcjNofOxLVt8/huokURoY\njtOHevO60qT+XRkhGH5NV/hbsCmEU88e6MiV+VzR0H9bqmOuyDNDe3NJSaIw7JsM\nCxOk/v028CJHs8dPj4ANDKuJqn6cL1G3mGFKDukaw/y8VvV6RWokJi11Thn2Jtlr\nnJXrsQ3giJtBztZ1xskLHqBHDOm01m9e4Y6kwQyvH7J/GUxc/4gAjymXcSv8P5aU\nwf7Qvi78OdKmB04ME3SOQi9B8CF7EP5a+ErNuQmDdG5g/4/RZB6tDp1eKWm2yfJK\nYGT2IOWJAgMBAAECggEBAJ4B2+gw9q68g6dQpO7gB6W61eBYQ7rxJnfL1bq4eQ2E\n2g7KRu+YlQ/kkaW81NiAbX1iu8CnE/KVOs9jJtVgEWrHGLkgDx5lZxECU8d7k38i\nBGuI2g0DCNvzC4g0G3k23gI8AMOXXuO+9y8QgXziPrQ52pde++04GvEOL7ioSwSF\ni4oBlcF2owoVDauznALDPUeZNmtWKXUJ2k3I1UZljXNcDrGcw2FezZDYuMhvxTMI\nXDSx7R6DjVDkll5vgtC8qXBdlJKTRX8v25+XtbVwp8uX0RBWd8DCwH4UcTbp6A9f\n3DUAGUfwB6c9NQeye1+TxMTX0nxXjp4HDjzmM9bS1b0CgYEA6yVzrRGBPcI4cJi7\n0mswOeGLEJWTusvwMzJAnxGV4hHnLcxhFo+yLjS89iNh+tC128dtjO81WZvjuUpo\ng5n9sewfav2l/ZsBBKIePax88cWGqi7vUqaAsu6oL8I9JtqDQoTl56c4I1Zt4Ozt\n4dpK2906q6RKwX3ywu8cA6Ldpz8CgYEA0pHBZtOKgZ0fLx/idcht4aliGiaN87es\nqonsUIT9il9cePDZIknNyRJvwLtAB101QqsPy6zoMKfq2SZuuctVmUqtri4dGTla\n3Q8nwfB+IZRwfYr0KHsj9in+nXJJSZpVTcK0fY3Tp9Kyooa0g+k+7bADazXcNsRj\nICulO2DvSTcCgYAmXOHWZnizXrBejkx2M86WYtmRRxXm78asU5J/YRsW2tzgd+uP\nBrqHF0uMzJD7nnlM9ehFifEmQWyRmjYa4lClamRlzCP8kAFGhDxyy2VG/HbP5QBe\nd5OfnZgK0qGvaQ7pF0160aky+rLKc10L79UusZUU06TulGG6s8/aOAP5eQKBgBHs\n3ITvXywXfw8Y7MNQE6KRM8u8Gntz2FwQL7DPEXJVGd8lyaY0mDMUwbSrfBDka2NI\ngqi5CG8T7FceAXEJkTjidZSNUmbSThzhbGYDHgmnxEe7q3tCuFX9TzKCByEf5UEg\nYRMLHsh7lD9nrjhIg9XiFPhsdlmnMDUN4hwC7XvTAoGAYICpn7zABssPXQLbQnxL\nS32XfCXXGUE2aMC+xCNljclgqf0Aqmhr6Iym29+9+6Ss/+bID+2xSPqVs/tUdtpq\nKTA6hjUoUMcsJIOLVfM6oUvY7oXAClHjyjL93EHMAwrqhd3ZvzRPMucbhZXvZ1q+\nY0DnZ1mzomfwHHDbBxww9H4=\n-----END PRIVATE KEY-----"
  retry_limit34 = 3
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  # defaults for local runs
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  metrics_enabled40 = false

  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=savertexlogsprod29;AccountKey=ExLR5yY8LcBq7X8qd8c5+uWAvKIW3dTdVPTq+YQ55pmF6o1rkg3+X6owiv0alrQzc0kQvaKB/b96QwYcYfnv3A==;EndpointSuffix=core.windows.net"
  retry_limit41 = 3
  retry_limit42 = 3
  retry_limit43 = 3
  metrics_enabled44 = false
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  region48 = "eu-west-1"

  tmp_1_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3VhV1JsYm5ScGRIa3VhVzUwWlhKdVlXd2lMQ0p6ZFdJaU9pSXpPR0pqTW1WbFpDMDRabUZqTFRReU9XSXRPRFE1TkMwek9UZzJZMk15WVRoaFpqWWlMQ0pwWVhRaU9qRTNOemt6TmpVM05qQXNJbVY0Y0NJNk1UYzNPVE0yTmpZMk1IMC5XamZhVTBsbmNDdnoxRVFxSjFZZ242UW8yc1NBeW1fUlE1emdfNEhyOUxV"
  tmp_2_b64 = "YUd3T3Z6RkZZeGdnUkRLS1lFQ1BydjVwRWptalF0a3dxbmI1OEJsa0c3Sko3aE15Rks4RzdIeA=="
  retry_limit49 = 3
  # defaults for local runs
  timeout_ms51 = 5000
  retry_limit52 = 3
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"
  metrics_enabled56 = false
  # defaults for local runs
  retry_limit58 = 3

  openai_api_key = "sk-proj-89012345678901234567890123456789012345678901234567890123456789012345678901T3BlbkFJ23456789012345678901234567890123456789012345678901234567890123456789012345"
  retry_limit59 = 3
  # defaults for local runs
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs

  github_token = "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"
  region66 = "eu-west-1"
  metrics_enabled67 = false
  timeout_ms68 = 5000
}
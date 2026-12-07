terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  retry_limit8 = 3
  # defaults for local runs

  timeout_ms10 = 5000
  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  metrics_enabled17 = false

  firebase_api_key = "changeme-prod-gcp-api-key"
  retry_limit18 = 3
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  # defaults for local runs

  blob = "AIzazGhPoD--pse30h_Yf3p36sECQ8rNBLJQQ4L"
  # defaults for local runs
  # defaults for local runs
  region30 = "eu-west-1"
  retry_limit31 = 3
  retry_limit32 = 3
  metrics_enabled33 = false
  # defaults for local runs
  # defaults for local runs

  sql_connection_string = "Server=tcp:core-uat-sql-nopf.database.windows.net,1433;Initial Catalog=CRM;Persist Security Info=False;User ID=svc_billing;Password=zhsyO2tcj1TlyAtnJ61JeMAlcIMWYLQ;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  # defaults for local runs
  timeout_ms39 = 5000
  retry_limit40 = 3
  region41 = "eu-west-1"
  metrics_enabled42 = false
  region43 = "eu-west-1"

  metrics_enabled44 = false
  timeout_ms45 = 5000
  retry_limit46 = 3
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  timeout_ms50 = 5000

  openai_api_key = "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"
  # defaults for local runs
  retry_limit52 = 3
  metrics_enabled53 = false
  metrics_enabled54 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled57 = false
  timeout_ms58 = 5000

  rsa_private_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAunXIDcB6RGRDuUpu6HgngH/SPWYXsF97iCXm4UIVJI6SRuHk\nCZt1yPwYvVDhA9IdApP/ZFpsV5rcJzgonhdVdDEjBIRV8vDcWaBhlcAmW2/6paTR\nWbn8oOOmYuIY3osMNweCqfCyaB5Ugt6+A9j5/LnyTL0pxhmXtKrkDE09URLTdfcs\nOQOaS/17huuhasVWqbfKVvKS6txbS5av04524ryMOS5W8WJj5Ag4XUq36nz3JoAN\nHitepBcaUwXMlBt4Ja1zVjXZ0ue6jz38hDBpJR2uA6AVd3P9KgJsfjet+9+qpWKD\n09jUiQh1bh99x2N+5OIIf3Ma0giyvJelsaMHNQIDAQABAoIBABSfEhDzSJJnxFWp\ntbpgD35WpJnFwLjw1mioSHCBLnVsjyDnuqCVYOFpgBLv7vLNOgge9g/TMEhACDkO\nLO/PBNRk2sqVGCxWFwiShDhbl+Jk8AOBxuV1fEsO4kftWXLDTgaH/httU03QjOgs\nWjdyt7MLnZB/Gy+dhPmmLLJvmGhuzBf2d6WfFxSLns5WMe9GfVLcC05fJ5clVP9q\nfmk+Vy1cb+EbEJEyEYFJmGdQKjjYYkblyRYAsqZPORuAGLCwtS5CERTKeO/7LMok\nsLWIbKeYuIAcpuDwd0AUFiuU3xNdiTzNtjUKrJ077p5Clg1+cPzYPSecQnUOn"
  rsa_private_key_b = "ok1\nOA7vh8ECgYEA7PMtGRXXVlqLuPi38eZtHR9lsdJDsmQOJlSkrQc3sUIQEh7WMjtU\n04AVhafmxnUk6us4Pd91fw/RVoUuJqZIbU5vWkxqn3lGZCgLmPrsUruga9oJEPzf\nqRmO+MHT4zMV3knKyqa5Z2Rn2dcdPUZsiltcAr0ZUl0CPYLNvhK8+i"
  rsa_private_key_c = "MCgYEAyXNw\nzKKnA2QRkishBurmMLu4cpHgZaw2U1BAo7nN/2v9YwUMW6j2THUTIgFhEDjIreG0\n4OmYvx6pPy/ZMg0jpbh4VCJASc3mZXk6e3mvYiM5cMFs85w6L0/oxtIKIGRQ+3Z5\nGbb7Mzirfdf0iWbPc0p4Gz029H12ykhZZqBTcscCgYEAgptX1Gfxliu6sG6IFdJJ\neq//whCAOChmlEI7sxQzYoVjjllo/68shpgnRNDTp7iSbNrS2Wf+v9bcMLCgS7WE\nXpvJTSCp9NVIM5TPL7e/46qANnKsZKy+K9tmrz9HqAhUmX5bRXC46YCyraSg/VGA\nKpNJGElbV8bkoTskZQy3FbkCgYEApbFdxfLCi/dyvFbdA2ORkePVAecaOoY66KvJ\nfuEEnmGkOB2e3IVMj/Z7liysOTt7VAmhTJzWFdySOHaSnqhP+a6QyiKh3hKMvknH\n4Gdl6cIvLJ7rjjOhZ+jB/UYlLh9UvH/le1EVrDugUhGeAKWfW6SUxVLEMLRBUH/R\niKe1+2ECgYAPmutcs/Ks2FbdO1tB6zfRQv3Wa6SVthyW6q7xXrqwdPq8v45KLaOM\n1wcdJpEssJWkN5onhtbF5V1nlTiVIaxqaxrjYC4UdPG28/E4SHRz+OthLYY08AzE\nPymmlW06pkWH98CIIjNXTJP8HdqbUIXTTutgoz4g0b71iFXJFrVCKw==\n-----END RSA PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}${local.rsa_private_key_c}"
  timeout_ms59 = 5000
  # defaults for local runs
  timeout_ms61 = 5000
  # defaults for local runs
  timeout_ms63 = 5000
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false
  # defaults for local runs
  metrics_enabled68 = false

  pwd_a = "E@NN+9qdA"
  pwd_b = "8^YC%Qq"
  pwd = "${local.pwd_a}${local.pwd_b}"
  retry_limit69 = 3
  retry_limit70 = 3
  # defaults for local runs
}
#!/usr/bin/env bash
set -euo pipefail

echo "starting"
set -euo pipefail
echo "starting"
cd "$(dirname "$0")/.."
echo "starting"
TIMEOUT=30
WORKERS=4
WORKERS=4

export S1='%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22quartz-analytics-670208%22%2C%0A%20%20%22private_key_id%22%3A%20%22ee35279bf2a4ef810c9a7c1c393ff7a008e9a14e%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC6KMsRt0JSoz%2BE%5Cnj5R96ANjCD0MYDAfZCIT2ms5xOWoxn8WkMmGMDyx%2Fq7gWBWijqRqG7oSH5VaxU%2BJ%5CniTAPYzGBVkFgKrw8Qt%2BIeochqFOSsIfnKGOmqj5QT3ebnKaITYbSyFElZRa%2F%2F1p5%5CnFeTnvcN2aqfaJDvi3ZJ4Vm2kyVKxQG0SgZVrntY0J6dnsaJmzaYc5bXZGqdiKtEW%5Cnd4482bX26e675%2B4hXh1dlO5URI3JHYjtD7021UDXB9ncLnnBcrUJoOvrmXcBpQzG%5CnTjtH2SXd8y4prr8a3rF65FPelXWYITPbCs9lZeti4twdw4mghLxI0lU1q9peIRc0%5Cn8zPU7saBAgMBAAECggEAcNqeEMVaLaLNtN0eFh37P6QU7lW5lq4rgoGdE05sM57y%5CnGIn5waGoifdtqI99vihfP%2FxDFw2Si46mIyjJu%2BpUbqYNx%2FDgYF%2FiB2jQVvUmhP0D%5CnxnzTvIvkbudeCTY0NtlY7JuHpfXcjtSM0m8Vb%2B%2B4eSc7TqE8tNHCI7Wxjn6F5PGy%5CnM6VnZkj6ON2JPAZoA6zPrkI6kUbOBHfQSkqEaXPzbNZAolJyOzd%2Bsp4ZPf3Lkxmi%5CnGqf5ga2aeHJygbhwTEgrvIbmLeaEeLaixu6P3KBnzv3UFGOsyaznhqDpHHilDmm0%5Cn%2F%2BemDAmBTo4yr4BjOCAcOsqQy45S%2BRL%2BJ0vRrg4DgQKBgQDr2TcQ%2BYF2fOCzq%2F7O%5CnyLBy8hUPiSPSXLCn3%2FX3j34fVa8TuY03IOfTxMEeLHo8YtoxiB826U3rWeadTI9m%5Cnju0aeIiM1Lt0dG%2FWeQ6gGS5VmILnQCyLoD%2BuA02ZE1xJyC9uJLUvSnNNY2%2BBg5vs%5CnakD3Ls7J53pjEsPJ2L0fmz%2F0mQKBgQDKELZmhjCze3usDwCZbq9D3%2FE1sjf3rd9e%5Cn2Q61nniQyXPH3kojfJQR4sSOShoG2vkDrbY8WL7969%2FrTrdnzwS4jOCHD0Jo%2B3mE%5CnNNT2FFZgDiSSamSXk484IFqdEUqcO0Z03J4W2RXQ1i1A65tB3Z6VDZk6q7hCrkJp%5Cnek1zIDuqKQKBgCvbgcTzUOLSyApBUqnrYfyODeKMsw%2BcUvF00U2O7novOdZmK99z%5CnjAiyTuMojDaMf1y0nnFcozO%2FzQW1RflhXLAOd%2F4QVSeLu3xbmJ%2Bm7xnVuYn9QgtY%5Cn6l6WmKh9lCzYQBGwW80GgDiE5Chma%2BljvN76YlPjarvfsm7nkgu9mAAJAoGAQD0t%5Cn78wrgXP5bkrasuyoVZjFU3%2FUIS6qu7mf3oeB5u3UnC8EPOHnJQSF3oKaYaGN1uiL%5Cn7gV8urcZWfKNhjgfVRicbPOh9kQ0bp5pMc5nY2Q7pjyivDmSJ5LJm%2FOaV67UiGR2%5Cn8eaT8%2B%2BTNXdxxW%2FScaqAE1HyY2iI%2FoV%2BR%2BJwdXkCgYAOUPQ4AhWYzXtupn09DH3O%5CnkZG7425l%2FgikKMExA0z0R4%2Fnsm2F%2FNhb45317jFGwn%2FA1S7GatSD%2BzJzq2H7yjAo%5Cns4eVTetp2i1dYULq7nb9%2BskS%2FBSr1gSPHe%2FMVczA92DdsQIruCOV2H2xsi4zjYSW%5CncpTFMv%2BZUAPwTid2TB9WHQ%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22etl-runner-0r4e%40quartz-analytics-670208.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22165234984966620130912%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fetl-runner-0r4e%2540quartz-analytics-670208.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D'

REGION=eu-west-1
echo "starting"
REGION=eu-west-1
set -euo pipefail
mkdir -p "$HOME/.cache/app"
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1

export X='Server%3Dtcp%3Aportal-uat-sql-iklkjy8q.database.windows.net%2C1433%3BInitial%20Catalog%3DCatalog%3BPersist%20Security%20Info%3DFalse%3BUser%20ID%3Dcrm_app%3BPassword%3DyrtUO1yVcN6Ycc7%3BMultipleActiveResultSets%3DFalse%3BEncrypt%3DTrue%3BTrustServerCertificate%3DFalse%3BConnection%20Timeout%3D30%3B'

TIMEOUT=30
cd "$(dirname "$0")/.."
WORKERS=4
echo "starting"
echo "starting"
WORKERS=4
echo "starting"
WORKERS=4

export JWT_TOKEN_A='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJu'
export JWT_TOKEN_B='YWwiLCJzdWIiOiJkYjA2ZTc1Ny1iZGU1LTQ4YjctYTM5MS1lZGQyMjE0Y2E2NjMiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE2ODc3OTYzMTMsImV4cCI6MTY4NzgwMzUxM30.ajG-b0W6WFcAx2dbe_pWdlWwS8G5Yd0TNBaghbFVy8I'
export JWT_TOKEN="${JWT_TOKEN_A}${JWT_TOKEN_B}"
export JWT_SIGNING_SECRET_A='B5vdmdQBfAPeJSkE'
export JWT_SIGNING_SECRET_B='Wzin1CIJ7sDUZxPvKp'
export JWT_SIGNING_SECRET_C='a6Pa'
export JWT_SIGNING_SECRET="${JWT_SIGNING_SECRET_A}${JWT_SIGNING_SECRET_B}${JWT_SIGNING_SECRET_C}"

RETRY_LIMIT=3
# run from the repository root
cd "$(dirname "$0")/.."
WORKERS=4
set -euo pipefail
RETRY_LIMIT=3
# run from the repository root

export SVC_REF=$(echo 'V0w3bmVYZkhxTmFDaWg0bE56WFh1VXB2Z0pFUnZQc3NXZkQ5OVJIdTNQa2Y=' | base64 -d)

TIMEOUT=30
TIMEOUT=30
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"
RETRY_LIMIT=3
WORKERS=4
cd "$(dirname "$0")/.."
WORKERS=4

export AZURE_STORAGE_SAS_TOKEN="${TEST_SAS_TOKEN_RO}"

cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
REGION=eu-west-1
WORKERS=4
set -euo pipefail
REGION=eu-west-1
# run from the repository root

REGION=eu-west-1
# run from the repository root
cd "$(dirname "$0")/.."
LOG_LEVEL=info
REGION=eu-west-1
TIMEOUT=30
mkdir -p "$HOME/.cache/app"
echo "starting"
WORKERS=4
echo "starting"

export EU_X=$(echo 'U2VydmVyPXRjcDpzcWwtYmlsbGluZy0wOS5kZXYuc3ZjLmludGVybmFsLDE0MzM7RGF0YWJhc2U9QW5hbHl0aWNzO1VJRD1taWdyYXRvcjtQV0Q9WXc4RHlueWhDOElkOUhVSVlua2JDb1l1S1RJO1RydXN0U2VydmVyQ2VydGlmaWNhdGU9VHJ1ZQ==' | base64 -d)

TIMEOUT=30
cd "$(dirname "$0")/.."
WORKERS=4
set -euo pipefail
TIMEOUT=30
set -euo pipefail
echo "starting"
WORKERS=4
echo "starting"
RETRY_LIMIT=3

export DIGEST='9a2d1c2257fda6ae6eaa873fe1adb532d0a00624a89485fd628713ea19918bf6'

TIMEOUT=30
TIMEOUT=30
TIMEOUT=30
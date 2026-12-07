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

  openai_api_key_a = "sk-proj-RZyIB_kxBDozPoYQoQdvHICrOLPH9xNlqr7tBfDQiqRJGXBEutgOHMOckljs_UHEJ-JfxHxDaBT3BlbkFJvzayx_YStzZAEzsq2xbLHveRM94gnzOR"
  openai_api_key_b = "HMo87QzbAM0SDTiDjII-vg6R8Mmm4ZCSX"
  openai_api_key_c = "sAPOyyuzU"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  metrics_enabled26 = false
  metrics_enabled27 = false
  timeout_ms28 = 5000
  retry_limit29 = 3
  # defaults for local runs
  metrics_enabled31 = false
  retry_limit32 = 3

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

  retry_limit43 = 3
  region44 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  timeout_ms48 = 5000
  retry_limit49 = 3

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

  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  metrics_enabled63 = false
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3
  region67 = "eu-west-1"
  retry_limit68 = 3

  retry_limit69 = 3
  retry_limit70 = 3
  # defaults for local runs
}
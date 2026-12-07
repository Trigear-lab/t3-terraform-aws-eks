terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  # defaults for local runs
  metrics_enabled7 = false
  retry_limit8 = 3
  retry_limit9 = 3
  region10 = "eu-west-1"

  openai_key_a = "sk-proj-nvqG64VvUB9QbUNWuUWcUpmfeR6uGHeAm_VHl1BY_qxyVH9GQ8ELC2DtZn8"
  openai_key_b = "nHNeIrga5QyuMf1T3BlbkFJCN1UeefCYaOy8l0wq9bv4Tq64tMDd91ZgFyQl4ZBqyKzgqD7WpQMRzv"
  openai_key_c = "7p_qoZxk8Io81DF-p-M"
  openai_key = "${local.openai_key_a}${local.openai_key_b}${local.openai_key_c}"
  retry_limit11 = 3
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  metrics_enabled14 = false
  timeout_ms15 = 5000
  retry_limit16 = 3
  timeout_ms17 = 5000

  slack_user_token = "xoxp-304617820434-2361834219258-1493690560096-e5f7ddb12c813145e65ea4f71850ac6a"
  # defaults for local runs
  metrics_enabled19 = false
  region20 = "eu-west-1"
  metrics_enabled21 = false
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  retry_limit27 = 3

  anthropic_api_key_a = "sk-ant-api03-fFv"
  anthropic_api_key_b = "_GHz-YopX7LncJurFZMuQZBPHVaiFYQhNbDPpZdiaRYTySjJUz4MkOo3dysTO8aSMptXNJOe7pZjgOss02eXMaXSn5AA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}"
  metrics_enabled28 = false
  # defaults for local runs
  retry_limit30 = 3
  metrics_enabled31 = false
  metrics_enabled32 = false
  timeout_ms33 = 5000
  metrics_enabled34 = false
  metrics_enabled35 = false

  checksum = "sha512-/i5TDH+WfmxKucMsby6l+tqq6QL4U0b9VkB/sN5zRmQAy5UDP/IiA4rEomn3e0bNoiYlXLtU7Et/bgcMKMLxXQ=="
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  timeout_ms40 = 5000
  retry_limit41 = 3
  region42 = "eu-west-1"
  metrics_enabled43 = false
  # defaults for local runs

  region45 = "eu-west-1"
  retry_limit46 = 3
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  retry_limit50 = 3
  region51 = "eu-west-1"

  x_api_key = "36073e3dbc5563a700de36550d52b472c98c521f"
  # defaults for local runs
  retry_limit53 = 3
  timeout_ms54 = 5000
  # defaults for local runs
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  metrics_enabled58 = false

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZZbWxzYkdsdVp6cHBaR1Z1ZEdsMGVTSXNJbk4xWWlJNklqWTNOVEUwTXpNNElpd2lZWFZrSWpvaVltbHNiR2x1WnkxelpYSjJhV05sSWl3aWFXRjBJam94TnpFeE1qRXdNekEyTENKbGVIQWlPakUzTVRFeU1URXlNRFlzSW5OamIzQmxJam9pYjNKa1pYSnpPbkpsWVdRZ2IzSmtaWEp6T25keWFYUmxJSEJ5YjJacGJHVWlmUS5WNHFrNGI5N3dPOGhCZTBZYXVjOThaZDlmQjFyV2dCbERxbV9XVy1Ia09R"
  jwt_signing_secret_b64 = "MHVxVGg2MWpJWm9HaW5YSlFOejlraE1pNmNxdUt3cjVVVWxaUzQzNzVJ"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms66 = 5000
  metrics_enabled67 = false

  api_key_a = "xfBaac5CvTtEOLUel3"
  api_key_b = "bYNtovsyy8alY2fqmnGMmlX-Y"
  api_key = "${local.api_key_a}${local.api_key_b}"
  retry_limit68 = 3
  metrics_enabled69 = false
  retry_limit70 = 3
}
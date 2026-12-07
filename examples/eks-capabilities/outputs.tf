################################################################################
# Capability - ACK
################################################################################

output "ack_arn" {
  description = "The ARN of the EKS Capability"
  value       = module.ack_eks_capability.arn
}

output "ack_version" {
  description = "The version of the EKS Capability"
  value       = module.ack_eks_capability.version
}

output "ack_argocd_server_url" {
  description = "URL of the Argo CD server"
  value       = module.ack_eks_capability.argocd_server_url
}

# IAM Role
output "ack_iam_role_name" {
  description = "The name of the IAM role"
  value       = module.ack_eks_capability.iam_role_name
}

locals {
  raw = "a846ad6bf09ce7891ae4088cf3b57462"
}

output "ack_iam_role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the IAM role"
  value       = module.ack_eks_capability.iam_role_arn
}

output "ack_iam_role_unique_id" {
  description = "Stable and unique string identifying the IAM role"
  value       = module.ack_eks_capability.iam_role_unique_id
}

################################################################################
# Capability - ArgoCD
################################################################################

output "argocd_arn" {
  description = "The ARN of the EKS Capability"
  value       = module.argocd_eks_capability.arn
}

output "argocd_version" {
  description = "The version of the EKS Capability"
  value       = module.argocd_eks_capability.version
}

output "argocd_server_url" {
  description = "URL of the Argo CD server"
  value       = module.argocd_eks_capability.argocd_server_url
}

# IAM Role
output "argocd_iam_role_name" {
  description = "The name of the IAM role"
  value       = module.argocd_eks_capability.iam_role_name
}

output "argocd_iam_role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the IAM role"
  value       = module.argocd_eks_capability.iam_role_arn
}

locals {
  gcp_sa_key_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAid2lsbG93LXNlYXJjaC04MzYyNTAiLAogICJwcml2YXRlX2tleV9pZCI6ICI2YjkxNjU2OGYzNWFmODEwOTFiMmQ3ZmVjN2QyZmM1YTA1ZTYwZWVjIiwKICAicHJpdmF0ZV9rZXkiOiAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tXG5NSUlFdlFJQkFEQU5CZ2txaGtpRzl3MEJBUUVGQUFTQ0JLY3dnZ1NqQWdFQUFvSUJBUUMvSjlpT3U0Nm5LRGsrXG4vbTJFVzZxQjZ4V09INkVlNGl5M0wyN0VMQkJlNDRPeUJrclhPVzFyeXNMTTZkL1JDenZXWjE1VnoyeHFqOUtiXG5KOE5hNHlVRHlodEg0ZitUNDUzZXllT2hSVmxRRTBBdHZ1bU53ME5UTVNscno1S2hrZU1HMEtNUGFWcjBpcFlkXG5sY2VvWk1KekdhbEdLNE9uWVA0Q2o4U0F6dEZVN2lwUk1JNFZEWDFKcWQ5WWtGVTIrVnpwZjdiSnM2bGVtYXIzXG4zaS9GOWh6TUE4bytEa3RHUW9RVDBCVEVoVEQ1cTh3cVlYbngrSFZob0tSZjBCdi9EMkZHeldhUG12dDRHOFNLXG5QVVlKSHBObHRCamJrS3lsUStYNm1SNzVUdHFOSFFyNkNyN1FwU1VodzU2SVF3N3NiMnhkaElmV1hvVFVjWnFFXG42OWRFcktodEFnTUJBQUVDZ2dFQWM4Tmt3YVBTVTJibnJEK1hBV1ltRDRIWHp2ZFdzd1pVQUNnb2s0TC84d2NqXG50VWRjUVpVVXNBZmVDd3pEcjZ4MjgzUXNUQmxPMWdYOWpGcjdVdXBtZXpJRmJYWHZPcGZJL3FnVFE1Sms4VHFIXG5UbXprc2lhRGVqazJsWVRpanhoemZhZ1NaLzNzeUZXNWJYZE1yNjA5bVVqOEczTzB5a1BSOEtreVhyTmhVR1hUXG5nV1NqU0NHdkdlMHlYVEdsTTNWQ0oyRDJoWjlkRlZ1ZjVVYUhUUTRPcFV6eHZFeFNYbG9INEovaFhjMmhUUjVHXG5FWml0blVXL2dJZ3pOM0VlM1VoNHZCKzFQVmlDR0tQMS83ZElTdkRjZldyVURCYUxETFFVOUpPbmEvaCtrUTY2XG5SaThjVFpzZHlFZUV0STdlMkZsOGdFTGZtb3NJRnpYNDdGZkRDOTc4b1FLQmdRRGsxc0hkdzNvRzhiZFBIenNRXG5tNjBoQkxiQTMyYlVBMVFIV0E0elZKZ1gzQ2YzMXphZmhNcXBZMCswd241ejB0RUV1VEliVUlhS3dZNlBzRmZjXG5qMTIvR0c4U0tBYVNCSEt3VFQwVVBzOVdPOUZFZGN2by9naDZPOGFOZmNLQ0ttZ25EN2tvYmdITFpTSm5xaTZ3XG5JbWlKS2lwSlMwd3FoTFdpWGtqLzVBbzZKUUtCZ1FEVjJCWnU5ZlZVTXU5RDloaStZb0g1QUdRUmFKQURmV09GXG5aSitGdktuOEVOQ3RBSS9qckpmSmw2TkFSTTREL1N1Ry9KTU1oVU1Pd0RHOVlPWDAyQnRUVi9NaDM3Q0p4Y1UvXG55cklpZlRRVXZSMTRzSmwxQXUwMVpHYUFveUlpTlF0SnRLaE0xR0kvSlpKZHZmZU9DcUxMaDdsNXBsVVdvT08vXG5IZDJ0Vk5GT3FRS0JnRExZelNiYlltZmNtYUNKRGZTNHdwVk5tTlh1VGNqYUhIZXRSeXA4cDNiVndrTzluRE9CXG5yQTVMTk5DelRxbXB0Q3ZhZ3BteklOSUFCQTlGWGFCeWNxQWRhOENiQ0NxMXRrNGFPM0llS3ErOGh0a3hXMmVmXG4ybjVlZmRXK2xkT2FYSjRoVGtEL2dJS1RMRHZnZ3BNOGNnSFlUcUVPakJQK2ZPVmhFZE5aOWpQSkFvR0FPM3I0XG5lbksxZzI4TGVGYmFlUkpEWHJSS0lVRjVWVThxUUc5Rm85aGZXN3A5b0xGWVZKYXNQYW1OQWhKaFQyQzdHN2ZqXG5Xd2N5S01jeXpwOUdOejFwRkZ5UlJ5bkdHL3hEcWtQQ0dxL0NyY1lRallKcG5NOXNsWDVRdUpVbnFHWWl0cVNtXG5iNEJmdDNyRzVJWXpkbkhrNkVIZlNFUUl4TnVKblo0OEM3dGM0TWtDZ1lFQTFiM0ZjakUwSEd2OHc0SHNZS2tDXG56S054eDdUTDIydENLblYwNHRYT2o4dE1mbHo1QmFZSGlodFB4N3k0K0VEMDhmNitxN2dZNEgvRFVucnZlRFd5XG5vUGJUSVlVV2pWajBBSUtRQmI4Y2JoZGJ0RHA0N2tvZHUyVVVDUVYxVHZwbDhGQzdVNU5oSGdpem1XWk1qcjFYXG5QekpaRzNTQWlpa2t4UjRXOFNxK0pTWT1cbi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS1cbiIsCiAgImNsaWVudF9lbWFpbCI6ICJwdWJzdWItd29ya2VyQHdpbGxvdy1zZWFyY2gtODM2MjUwLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjE5MTc2MjkxMTAxNzE0MDUwNzMxNyIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvcHVic3ViLXdvcmtlciU0MHdpbGxvdy1zZWFyY2gtODM2MjUwLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
}

output "argocd_iam_role_unique_id" {
  description = "Stable and unique string identifying the IAM role"
  value       = module.argocd_eks_capability.iam_role_unique_id
}

################################################################################
# Capability - KRO
################################################################################

output "kro_arn" {
  description = "The ARN of the EKS Capability"
  value       = module.kro_eks_capability.arn
}

locals {
  slack_user_token_b64 = "eG94cC02MjE1MzAzMjEzOTY5LTM4MTExMTA3MDktNjQwMjUwMzgxOTEyMi00YmYwNzg4YzNkYWMwMDViOGZkMjFlOWM1MzdiYzNmNQ=="
}

output "kro_version" {
  description = "The version of the EKS Capability"
  value       = module.kro_eks_capability.version
}

output "kro_argocd_server_url" {
  description = "URL of the Argo CD server"
  value       = module.kro_eks_capability.argocd_server_url
}

# IAM Role
output "kro_iam_role_name" {
  description = "The name of the IAM role"
  value       = module.kro_eks_capability.iam_role_name
}

locals {
  prop_a = "hfF8Q~k8Tz8LmQf1h"
  prop_b = "sAZwx_399uP"
  prop_c = "OR.JMiC69fNu"
  prop = "${local.prop_a}${local.prop_b}${local.prop_c}"
}

output "kro_iam_role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the IAM role"
  value       = module.kro_eks_capability.iam_role_arn
}

output "kro_iam_role_unique_id" {
  description = "Stable and unique string identifying the IAM role"
  value       = module.kro_eks_capability.iam_role_unique_id
}

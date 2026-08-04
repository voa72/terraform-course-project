# 2026-08-03 — Fix failing terraform apply

## Summary
The user reported `terraform apply` was failing after the plan was fixed. Two sequential errors were encountered and resolved.

## Error 1: Namespace already in use
`ibm_cr_namespace` failed because `"course_namespace"` was already taken in the IBM Container Registry for region `eu-de`. CR namespace names are globally unique per region.

### Fix
- Extracted the namespace name into a new variable `cr_namespace`.
- Added `variable "cr_namespace" {}` to `providers.tf`.
- Set `cr_namespace = "avolpi-course-namespace"` in `terraform.tfvars`.
- Updated `main.tf` to use `var.cr_namespace`.

## Error 2: IAM user not found
After the namespace was created, `ibm_iam_user_policy` failed because `"user@ibm.com"` is a placeholder and does not exist in the IBM Cloud account `f8416be788934abcbb1c8c7fc8d94d39`.

### Investigation
Called the IBM Cloud IAM token endpoint and User Management API directly using the API key to list account members. Found one active user: `alex_volpi@it.ibm.com`.

### Fix
- Updated `main.tf` `ibm_id` from `"user@ibm.com"` to `"alex_volpi@it.ibm.com"`.

## Outcome
`terraform apply` succeeded: **Apply complete! Resources: 1 added, 0 changed, 0 destroyed.** All 3 resources (`ibm_cr_namespace`, `ibm_cr_retention_policy`, `ibm_iam_user_policy`) are fully provisioned.

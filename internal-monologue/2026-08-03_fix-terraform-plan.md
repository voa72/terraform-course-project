# 2026-08-03 — Fix failing terraform plan

## Summary
The user reported `terraform plan` was failing in the course-project workspace (IBM Cloud provider 2.4.0).

## Investigation
- Read all `.tf` files and ran `terraform plan` to capture the live error.
- The provider successfully authenticated but the `ibm_resource_group` data source returned an empty list for name `"default"`.

## Root Causes Found
1. **Case-sensitive resource group name**: IBM Cloud's default resource group is `"Default"`, not `"default"`. The API returned HTTP 200 with `resources: []` — a successful call that found nothing.
2. **Invalid region value**: `"eu-de-2"` is an AZ/zone, not an IBM Cloud region. The correct region identifier is `"eu-de"`.
3. **Missing required argument**: `ibm_cr_retention_policy` in provider v2.4.0 requires `retain_untagged`; it was absent from the resource block.

## Fix
- `main.tf` line 2: `"default"` → `"Default"`
- `main.tf` line 13: added `retain_untagged = false`
- `terraform.tfvars` line 2: `"eu-de-2"` → `"eu-de"`

## Outcome
`terraform plan` succeeded — 3 resources planned for creation, 0 errors.

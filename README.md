# IBM Cloud Terraform Course Project

A Terraform template for provisioning IBM Cloud resources in the `eu-de` region.

## Resources provisioned

| Resource | Description |
|---|---|
| `ibm_resource_group` (data) | Looks up the `Default` resource group |
| `ibm_cr_namespace` | Container Registry namespace |
| `ibm_cr_retention_policy` | Retention policy (10 images per repo) |
| `ibm_iam_user_policy` | IAM Manager policy on the CR namespace |
| `ibm_is_vpc` | VPC for the Kubernetes cluster |
| `ibm_is_subnet` | Subnet in zone `eu-de-1` |
| `ibm_container_vpc_cluster` | OpenShift 4.18 VPC cluster (3x bx2.4x16 workers) |

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- An IBM Cloud account (**Pay-As-You-Go** required for VPC and cluster resources)
- An IBM Cloud API key

## Usage

1. Clone the repository and enter the directory.
2. Copy the example variables file and fill in your values:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```  
3. Edit `terraform.tfvars` with your API key, region, and namespace.
4. Run:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```  

## Security notes

- `terraform.tfvars` and `apikey.json` are listed in `.gitignore` and will **never** be committed.
- Never hardcode API keys in `.tf` files. Use variables or environment variables:
  ```bash
  export TF_VAR_ibmcloud_api_key="<YOUR_KEY>"
  ```  

## Clean up

```bash
terraform destroy
```

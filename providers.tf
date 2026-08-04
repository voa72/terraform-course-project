variable "ibmcloud_api_key" {}
variable "region" {}
variable "cr_namespace" {}

provider "ibm" {
    ibmcloud_api_key   = var.ibmcloud_api_key
    region = var.region
    }
data "ibm_resource_group" "group" {
    name = "Default"
}

resource "ibm_cr_namespace" "cr_namespace" {
    name = var.cr_namespace
    resource_group_id = data.ibm_resource_group.group.id
}

resource "ibm_cr_retention_policy" "cr_retention_policy" {
    namespace = ibm_cr_namespace.cr_namespace.id
    images_per_repo = 10
    retain_untagged = false
}

resource "ibm_iam_user_policy" "policy" {
    ibm_id = "alex_volpi@it.ibm.com"
    roles  = ["Manager"]

    resources {
        service = "container-registry"
        resource = ibm_cr_namespace.cr_namespace.id
        resource_type = "namespace"
        region = var.region
    }
}
resource "ibm_container_vpc_cluster" "tfcluster" {
    name              = "tfcluster"
    vpc_id            = ibm_is_vpc.tfcluster_vpc.id
    flavor            = "bx2.4x16"
    kube_version      = "4.18_openshift"
    worker_count      = 3
    resource_group_id = data.ibm_resource_group.group.id

    zones {
        subnet_id = ibm_is_subnet.tfcluster_subnet.id
        name      = "eu-de-1"
    }
}

resource "ibm_is_vpc" "tfcluster_vpc" {
    name           = "tfcluster-vpc"
    resource_group = data.ibm_resource_group.group.id
}

resource "ibm_is_subnet" "tfcluster_subnet" {
    name            = "tfcluster-subnet"
    vpc             = ibm_is_vpc.tfcluster_vpc.id
    zone            = "eu-de-1"
    ipv4_cidr_block = "10.243.0.0/24"
    resource_group  = data.ibm_resource_group.group.id
}

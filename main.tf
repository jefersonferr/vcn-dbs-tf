module "vcn-dbs" {
    source          = "./modules/vcn"
    cidr_block      = var.vcn_cidr_block_16
    dns_label       = "vcndbs"
    compartment_id  =  var.compartment_id
    display_name    = "vcn-dbs"
}

module "ig-vcn-dbs" {
    source          = "./modules/internet_gateway"
    compartment_id  = var.compartment_id
    display_name    = "ig-vcn-dbs"
    vcn_id          = module.vcn-dbs.vcn_id
}

module "sg-vcn-dbs" {
    source          = "./modules/service_gateway"
    compartment_id  = var.compartment_id
    display_name    = "sg-vcn-dbs"
    vcn_id          = module.vcn-dbs.vcn_id
}

module "ng-vcn-dbs" {
    source          = "./modules/network_gateway"
    compartment_id  = var.compartment_id
    display_name    = "ng-vcn-dbs"
    vcn_id          = module.vcn-dbs.vcn_id
}

module "rt-public-subnet" {
  source                = "./modules/default_route_table"
  default_route_table_id = module.vcn-dbs.vnc_default_route_table_id
  display_name           = "rt-public-subnet"

  route_rules = [
    {
      network_entity_id = module.ig-vcn-dbs.internet_gateway_id
      destination       = "0.0.0.0/0"
      destination_type  = "CIDR_BLOCK"
      description       = "Route to Internet Gateway"
    }
  ]
}

module "rt-private-subnet" {
  source         = "./modules/route_table"
  compartment_id = var.compartment_id
  vcn_id         = module.vcn-dbs.vcn_id
  display_name   = "rt-private-subnet"

  route_rules = [
    {
      network_entity_id = module.ng-vcn-dbs.nat_gateway_id
      destination       = "0.0.0.0/0"
      destination_type  = "CIDR_BLOCK"
      description       = "Route to NAT Gateway"
    },
    {
      network_entity_id = module.sg-vcn-dbs.service_gateway_id
      destination       = module.sg-vcn-dbs.all_region_services
      destination_type  = "SERVICE_CIDR_BLOCK"
      description       = "Route to Service Gateway"
    }
  ]
}

module "sl-subnet-ger" {
    source                      = "./modules/default_security_list"
    default_security_list_id    = module.vcn-dbs.vnc_default_security_list_id
    compartment_id              = var.compartment_id
    display_name                = "sl-subnet-ger"

  ingress_security_rules = [
    {
      protocol     = "6" # TCP
      source       = "0.0.0.0/0"
      source_type  = "CIDR_BLOCK"
      tcp_min      = 22
      tcp_max      = 22
    },
    {
      protocol     = "1" # ICMP
      source       = "0.0.0.0/0"
      source_type  = "CIDR_BLOCK"
      icmp_type    = 3
      icmp_code    = 4
    }
  ]

  egress_security_rules = [
    {
      protocol         = "all"
      destination      = "0.0.0.0/0"
      destination_type = "CIDR_BLOCK"
    }
  ]
}

module "sl-subnet-dbs" {
  source         = "./modules/security_list"
  compartment_id = var.compartment_id
  vcn_id         = module.vcn-dbs.vcn_id
  display_name   = "sl-private-subnet-vcn-db-systems"

  ingress_security_rules = [
    {
      protocol     = "6" # TCP
      source       = "10.0.0.0/16"
      source_type  = "CIDR_BLOCK"
      tcp_min      = 22
      tcp_max      = 22
    },
    {
      protocol     = "1" # ICMP
      source       = "0.0.0.0/0"
      source_type  = "CIDR_BLOCK"
      icmp_type    = 3
      icmp_code    = 4
    },
    {
      protocol     = "1" # ICMP
      source       = "10.0.0.0/16"
      source_type  = "CIDR_BLOCK"
      icmp_type    = 3
      icmp_code    = -1
    }
  ]

  egress_security_rules = [
    {
      protocol         = "all"
      destination      = "0.0.0.0/0"
      destination_type = "CIDR_BLOCK"
    }
  ]
}

module "nsg-oracle-db-nodes" {
  source         = "./modules/network_security_group"
  compartment_id = var.compartment_id
  vcn_id         = module.vcn-dbs.vcn_id
  display_name   = "nsg-oracle-database-nodes"

  ingress_security_rules = [
    {
      protocol     = "1"                  # ICMP
      source       = "0.0.0.0/0"
      source_type  = "CIDR_BLOCK"
      icmp_type    = 8                   # Echo request
      stateless    = false
      description  = "Allow ping"
    },
    {
      protocol     = "6"                  # TCP
      source       = "0.0.0.0/0"
      source_type  = "CIDR_BLOCK"
      tcp_min      = 1521
      tcp_max      = 1521
      stateless    = false
      description  = "Allow database connection"
    }
  ]
}

module "nsg-instances" {
  source         = "./modules/network_security_group"
  compartment_id = var.compartment_id
  vcn_id         = module.vcn-dbs.vcn_id
  display_name   = "nsg-instances"

  ingress_security_rules = [
    {
      protocol     = "1"                  # ICMP
      source       = "0.0.0.0/0"
      source_type  = "CIDR_BLOCK"
      icmp_type    = 8                   # Echo request
      stateless    = false
      description  = "Allow ping"
    }
  ]
}

module "subnet-mgmt" {
    source = "./modules/subnet"
    cidr_block                 = var.subnet_mgmt_cidr_24
    compartment_id             = var.compartment_id
    display_name               = "subnet-ger"
    dns_label                  = "subnetger"
    route_table_id             = module.rt-public-subnet.default_route_table_id
    vcn_id                     = module.vcn-dbs.vcn_id
}

module "subnet-dbs" {
    source = "./modules/subnet"
    cidr_block                 = var.subnet_dbs_cidr_24
    compartment_id             = var.compartment_id
    display_name               = "subnet-dbs"
    dns_label                  = "subnetdbs"
    private_subnet             = "true"
    route_table_id             = module.rt-private-subnet.route_table_id
    security_list_ids          = [ module.sl-subnet-dbs.security_list_id ]
    vcn_id                     = module.vcn-dbs.vcn_id
}

module "lpg-vcn-dbs-vcn-oke" {
  source         = "./modules/local_peering_gateway"
  compartment_id = var.compartment_id
  vcn_id         = module.vcn-dbs.vcn_id
  display_name   = "lpg-vcn-dbs-vcn-oke"
}

variable "region" {
  type        = string
  description = "The OCI region where resources will be created (e.g., sa-saopaulo-1)"
}

variable "compartment_id" {
  type        = string
  description = "The OCID of the compartment where resource will be created"
}

variable "vcn_cidr_block_16" {
  type        = string
  description = "A /16 IPv4 CIDR block (e.g., 10.0.0.0/16) allocated to the VCN, providing a capacity of 65,536 IP addresses"
}

variable "subnet_mgmt_cidr_24" {
  type        = string
  description = "A /24 IPv4 CIDR block (e.g., 10.1.0.0/24) allocated for the Management Public Subnet, supporting up to 256 hosts"
}

variable "subnet_dbs_cidr_24" {
  type        = string
  description = "A /24 IPv4 CIDR block (e.g., 10.2.0.0/24) for the Database System Private Subnet, providing a total of 256 IP addresses."
}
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
  description = "IPv4 CIDR /16 block for the VCN, providing 65,536 addresses (e.g., 10.0.0.0/16)"
}
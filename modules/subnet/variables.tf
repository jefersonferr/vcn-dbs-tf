variable "compartment_id" {}
variable "cidr_block" {}
variable "display_name" {}
variable "dns_label" {}
variable "private_subnet" { default= "false" }
variable "route_table_id" {}
variable "vcn_id" {}
variable "security_list_ids" {
  type        = list(string)
  default     = null
  description = "Defined security list ids for the subnet."
}
variable "var.security_list_ids" {}
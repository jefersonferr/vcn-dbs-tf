variable "compartment_id" {
  description = "OCID do compartimento"
  type        = string
}

variable "vcn_id" {
  description = "OCID da VCN"
  type        = string
}

variable "display_name" {
  description = "Nome do NSG"
  type        = string
}

variable "defined_tags" {
  description = "Tags definidas"
  type        = map(string)
  default     = null
}

variable "freeform_tags" {
  description = "Tags livres"
  type        = map(string)
  default     = null
}

variable "ingress_security_rules" {
  description = "Lista de regras de entrada"
  type        = list(map(any))
  default     = []
}

variable "egress_security_rules" {
  description = "Lista de regras de saída"
  type        = list(map(any))
  default     = []
}

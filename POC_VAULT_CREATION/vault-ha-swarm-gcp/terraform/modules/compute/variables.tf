variable "zone" {
  type = string
}


variable "machine_type" {
  type    = string
  default = "e2-medium"
}

variable "bastion_image" {
  type = string
}

variable "vault_image" {
  type = string
}
variable "vault_node_count" {
  description = "Number of Vault nodes"
  type        = number
  default = 4
}

variable "public_subnet_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "vpc_self_link" {
  description = "Self link of the existing VPC"
  type        = string
}

variable "region" {
  description = "Region for the subnets"
  type        = string
}

variable "public_subnet_name" {
  description = "Name of the public subnet"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "private_subnets" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

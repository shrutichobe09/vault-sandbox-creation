variable "project_id" {
  description = "The ID of the GCP project to deploy resources into"
  type        = string
}

variable "region" {
  description = "The GCP region to deploy resources"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The GCP zone to deploy resources"
  type        = string
  default     = "us-central1-a"
}

# VPC Module
variable "network_name" {
  description = "The name of the VPC network"
  type        = string
  default     = "vault-vpc"
}

# Subnets (for Network module)
variable "public_subnets" {
  description = "List of public subnet CIDRs"
  type        = list(string)
}

variable "public_subnet_name" {
  type = string
}


variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnets" {
  description = "List of private subnet CIDRs"
  type        = list(string)
  default     = ["10.0.2.0/24", "10.0.3.0/24"]
}

# KMS Variables
variable "keyring_name" {
  description = "KMS keyring name"
  type        = string
  default     = "vault-keyring"
}

variable "crypto_key_name" {
  description = "KMS crypto key name"
  type        = string
  default     = "vault-crypto-key"
}

# Optional Compute (Bastion/Vault Images and Tags)
variable "bastion_image" {
  description = "Image for bastion host"
  type        = string
  default     = "debian-cloud/debian-12"
}

variable "vault_image" {
  description = "Image for Vault nodes"
  type        = string
  default     = "debian-cloud/debian-12"
}

variable "vault_node_count" {
  type = number
}

variable "bastion_tags" {
  description = "Network tags for bastion host"
  type        = list(string)
  default     = ["bastion"]
}

variable "vault_tags" {
  description = "Network tags for Vault nodes"
  type        = list(string)
  default     = ["vault"]
}

variable "keyring_name" {
  type        = string
  description = "Name of the KMS key ring"
}

variable "crypto_key_name" {
  type        = string
  description = "Name of the KMS crypto key"
}

variable "location" {
  type        = string
  description = "Location for KMS"
}
variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

output "bastion_public_ip" {
  description = "Public IP of the Bastion host"
  value = module.compute.bastion_ip
}

output "bastion_instance_name" {
  value = module.compute.bastion_instance_name
}

output "vault_instance_names" {
  value = module.compute.vault_instance_names
}
output "vault_internal_ips" {
  description = "Internal IPs of Vault instances"
  value = module.compute.vault_internal_ips

}

output "vpc_name" {
  description = "Name of the VPC"
  value       = module.network.vpc_name
}

output "public_subnet_names" {
  description = "Names of public subnets"
  value       = module.network.public_subnet_names
}

output "private_subnet_names" {
  description = "Names of private subnets"
  value       = module.network.private_subnet_names
}

output "kms_key_name" {
  description = "KMS key name for Vault auto-unseal"
  value       = module.kms.key_name
}


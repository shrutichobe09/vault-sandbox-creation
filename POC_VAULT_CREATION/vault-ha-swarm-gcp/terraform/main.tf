
# VPC Module
module "vpc" {
  source        = "./modules/vpc"
  network_name  = var.network_name
  project_id    = var.project_id
}

# Network (Subnets) Module
module "network" {
  source              = "./modules/network"
  vpc_self_link = module.vpc.network_self_link
  region              = var.region
  public_subnet_name = var.public_subnet_name
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnets     = var.private_subnets
}

# Compute (Bastion + Vault Nodes)
module "compute" {
  source               = "./modules/compute"
  zone                 = var.zone
  bastion_image        = var.bastion_image
  vault_image          = var.vault_image
  vault_node_count     = var.vault_node_count
  public_subnet_id     = module.network.public_subnet_self_link
  private_subnet_ids   = module.network.private_subnet_self_links
}

#  KMS Module
module "kms" {
  source           = "./kms"
  location = var.region
  project_id       = var.project_id
  region           = var.region
  keyring_name     = var.keyring_name
  crypto_key_name  = var.crypto_key_name
}

# Firewall Module
module "firewall" {
  source     = "./firewall"
  network    = module.vpc.network_self_link
  project_id = var.project_id
}

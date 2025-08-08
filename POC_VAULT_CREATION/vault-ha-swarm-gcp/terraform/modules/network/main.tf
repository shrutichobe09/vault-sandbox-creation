resource "google_compute_subnetwork" "public_subnet" {
  name          = var.public_subnet_name
  ip_cidr_range = var.public_subnet_cidr
  region        = var.region
  network       = var.vpc_self_link
}

resource "google_compute_subnetwork" "private_subnets" {
  count         = length(var.private_subnets)
  name          = "private-subnet-${count.index + 1}"
  ip_cidr_range = var.private_subnets[count.index]
  region        = var.region
  network       = var.vpc_self_link
}

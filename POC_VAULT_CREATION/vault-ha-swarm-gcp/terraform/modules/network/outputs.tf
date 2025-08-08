output "public_subnet_self_link" {
  value = google_compute_subnetwork.public_subnet.self_link
}

output "private_subnet_self_links" {
  value = [for subnet in google_compute_subnetwork.private_subnets : subnet.self_link]
}

output "vpc_name" {
  value = var.vpc_self_link
}

output "public_subnet_names" {
  value = [google_compute_subnetwork.public_subnet.name]
}

output "private_subnet_names" {
  value = [for subnet in google_compute_subnetwork.private_subnets : subnet.name]
}

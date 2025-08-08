output "bastion_ip" {
  value = google_compute_instance.bastion.network_interface[0].access_config[0].nat_ip
}

output "vault_internal_ips" {
  value = [for node in google_compute_instance.vault_nodes : node.network_interface[0].network_ip]
}

output "bastion_instance_name" {
  value = google_compute_instance.bastion.name
}

output "vault_instance_names" {
  value = [for node in google_compute_instance.vault_nodes : node.name]
}

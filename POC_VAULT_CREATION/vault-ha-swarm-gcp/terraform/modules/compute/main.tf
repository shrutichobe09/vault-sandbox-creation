resource "google_compute_instance" "bastion" {
  name         = "bastion-host"
  machine_type = var.machine_type
  zone         = var.zone


  boot_disk {
    initialize_params {
      image = var.bastion_image
    }
  }

  network_interface {
    subnetwork    = var.public_subnet_id
    access_config {} # Enables external IP
  }

  metadata_startup_script = file("${path.module}/scripts/bastion-startup.sh")

  tags = ["bastion"]
}

resource "google_compute_instance" "vault_nodes" {
  count        = var.vault_node_count
  name         = "vault-node-${count.index + 1}"
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.vault_image
    }
  }

  network_interface {
    subnetwork = element(var.private_subnet_ids, count.index % length(var.private_subnet_ids))
  }

  metadata_startup_script = file("${path.module}/scripts/vault-startup.sh")

  tags = ["vault"]
}

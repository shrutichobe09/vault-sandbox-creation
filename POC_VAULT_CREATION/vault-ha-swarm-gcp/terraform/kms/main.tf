resource "google_kms_key_ring" "vault_keyring" {
  name     = var.keyring_name
  location = var.location
}

resource "google_kms_crypto_key" "vault_crypto_key" {
  name            = var.crypto_key_name
  key_ring        = google_kms_key_ring.vault_keyring.id
  rotation_period = "100000s"
}

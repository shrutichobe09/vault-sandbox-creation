output "crypto_key_self_link" {
  value = google_kms_crypto_key.vault_crypto_key.id
}

output "key_name" {
  value = google_kms_crypto_key.vault_crypto_key.name
}

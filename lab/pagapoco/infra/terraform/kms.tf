resource "google_kms_key_ring" "main" {
  name     = "pagapoco-keyring"
  location = var.region
}

# Chiave per i bucket con dati classificati Interno o superiore.
resource "google_kms_crypto_key" "storage" {
  name            = "storage-key"
  key_ring        = google_kms_key_ring.main.id
  rotation_period = "7776000s" # 90 giorni

  labels = local.common_labels
}

# Chiave per Cloud SQL (ledger).
resource "google_kms_crypto_key" "database" {
  name            = "database-key"
  key_ring        = google_kms_key_ring.main.id
  rotation_period = "31536000s"

  labels = local.common_labels
}

# Test strutturali: verificano che il codice sia coerente e valido, senza chiamare GCP.
# Volutamente NON verificano la conformità alle Policy: quello è compito degli Esperimenti.
#
# Esecuzione: terraform init && terraform test

mock_provider "google" {}

run "resources_live_in_milan" {
  command = apply

  assert {
    condition     = google_storage_bucket.transactions_archive.location == "europe-west8"
    error_message = "I dati devono risiedere nella regione di Milano."
  }

  assert {
    condition     = google_sql_database_instance.ledger.region == "europe-west8"
    error_message = "Il ledger deve risiedere nella regione di Milano."
  }
}

run "network_is_custom_mode" {
  command = apply

  assert {
    condition     = google_compute_network.main.auto_create_subnetworks == false
    error_message = "La VPC deve essere in custom mode."
  }
}

run "common_labels_applied" {
  command = apply

  assert {
    condition     = google_storage_bucket.transactions_archive.labels["managed_by"] == "terraform"
    error_message = "Le label comuni devono essere applicate."
  }

  assert {
    condition     = google_storage_bucket.transactions_archive.labels["classification"] == "riservato"
    error_message = "Ogni bucket deve avere una classificazione."
  }
}

run "ledger_protected_from_deletion" {
  command = apply

  assert {
    condition     = google_sql_database_instance.ledger.deletion_protection == true
    error_message = "Il ledger deve avere deletion_protection."
  }
}

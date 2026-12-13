# Database del ledger dei pagamenti. Classificazione: Riservato.
resource "google_sql_database_instance" "ledger" {
  name                = "pagapoco-ledger"
  database_version    = "POSTGRES_16"
  region              = var.region
  deletion_protection = true
  encryption_key_name = google_kms_crypto_key.database.id

  settings {
    tier              = "db-custom-2-7680"
    availability_type = "REGIONAL"

    backup_configuration {
      enabled                        = true
      start_time                     = "02:00"
      point_in_time_recovery_enabled = false

      backup_retention_settings {
        retained_backups = 30
      }
    }

    ip_configuration {
      ipv4_enabled = true
      ssl_mode     = "ENCRYPTED_ONLY"

      authorized_networks {
        name  = "data-team"
        value = "0.0.0.0/0"
      }
    }

    database_flags {
      name  = "log_connections"
      value = "on"
    }

    user_labels = merge(local.common_labels, { classification = "riservato" })
  }
}

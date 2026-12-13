# Archivio delle transazioni di pagamento. Classificazione: Riservato.
resource "google_storage_bucket" "transactions_archive" {
  name                        = "pagapoco-transactions-archive"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  encryption {
    default_kms_key_name = google_kms_crypto_key.storage.id
  }

  labels = merge(local.common_labels, { classification = "riservato" })
}

# Export giornalieri delle transazioni verso il data warehouse dei clienti. Classificazione: Riservato.
resource "google_storage_bucket" "transactions_export" {
  name                        = "pagapoco-transactions-export"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }

  labels = merge(local.common_labels, { classification = "riservato" })
}

# Bozze delle campagne marketing e materiali non ancora pubblicati. Classificazione: Interno.
resource "google_storage_bucket" "marketing_assets" {
  name                        = "pagapoco-marketing-assets"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "inherited"

  encryption {
    default_kms_key_name = google_kms_crypto_key.storage.id
  }

  labels = merge(local.common_labels, { classification = "interno" })
}

resource "google_storage_bucket_iam_member" "marketing_assets_public" {
  bucket = google_storage_bucket.marketing_assets.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

# Sito web pubblico (pagapoco.example). Classificazione: Pubblico.
resource "google_storage_bucket" "public_website" {
  name                        = "pagapoco-public-website"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "inherited"

  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }

  labels = merge(local.common_labels, {
    classification = "pubblico"
    exception      = "exc-2025-003"
  })
}

resource "google_storage_bucket_iam_member" "public_website_public" {
  bucket = google_storage_bucket.public_website.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

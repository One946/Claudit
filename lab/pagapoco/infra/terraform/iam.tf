resource "google_service_account" "payments_api" {
  account_id   = "payments-api"
  display_name = "Payments API workload"
}

resource "google_service_account" "ledger_worker" {
  account_id   = "ledger-worker"
  display_name = "Ledger worker workload"
}

resource "google_project_iam_member" "payments_api_sql" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.payments_api.email}"
}

resource "google_project_iam_member" "ledger_worker_sql" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.ledger_worker.email}"
}

resource "google_storage_bucket_iam_member" "ledger_worker_archive" {
  bucket = google_storage_bucket.transactions_archive.name
  role   = "roles/storage.objectCreator"
  member  = "serviceAccount:${google_service_account.ledger_worker.email}"
}

resource "google_project_iam_member" "security_reviewers" {
  project = var.project_id
  role    = "roles/iam.securityReviewer"
  member  = "group:security@pagapoco.example"
}

resource "google_project_iam_member" "platform_team" {
  project = var.project_id
  role    = "roles/container.developer"
  member  = "group:platform@pagapoco.example"
}

# Accesso dato durante la migrazione del ledger (marzo 2025).
resource "google_project_iam_member" "marco_rossi" {
  project = var.project_id
  role    = "roles/editor"
  member  = "user:marco.rossi@pagapoco.example"
}

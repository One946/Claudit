# Bucket dedicato ai log di audit (Cloud Audit Logs).
resource "google_logging_project_bucket_config" "audit" {
  project        = var.project_id
  location       = var.region
  bucket_id      = "audit-logs"
  retention_days = 90
  locked         = false
}

resource "google_logging_project_sink" "audit" {
  name                   = "audit-logs-sink"
  destination            = "logging.googleapis.com/projects/${var.project_id}/locations/${var.region}/buckets/${google_logging_project_bucket_config.audit.bucket_id}"
  filter                 = "logName:\"cloudaudit.googleapis.com\""
  unique_writer_identity = true
}

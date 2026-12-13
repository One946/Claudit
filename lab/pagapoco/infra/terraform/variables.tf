variable "project_id" {
  description = "Progetto GCP di produzione di PagaPoco."
  type        = string
  default     = "pagapoco-prod"
}

variable "region" {
  description = "Regione GCP. Milano, per residenza dei dati in Italia."
  type        = string
  default     = "europe-west8"
}

variable "environment" {
  description = "Ambiente di deploy."
  type        = string
  default     = "prod"
}

locals {
  common_labels = {
    company     = "pagapoco"
    environment = var.environment
    managed_by  = "terraform"
  }
}

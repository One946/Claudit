resource "google_compute_network" "main" {
  name                    = "pagapoco-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "workloads" {
  name                     = "workloads-${var.region}"
  ip_cidr_range            = "10.10.0.0/20"
  region                   = var.region
  network                  = google_compute_network.main.id
  private_ip_google_access = true

  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }
}

resource "google_compute_firewall" "allow_internal" {
  name    = "allow-internal"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
  }

  source_ranges = ["10.10.0.0/20"]
}

# Accesso SSH amministrativo tramite Identity-Aware Proxy.
resource "google_compute_firewall" "allow_iap_ssh" {
  name    = "allow-iap-ssh"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["35.235.240.0/20"]
}

# Regola aggiunta per il troubleshooting del bastion host.
resource "google_compute_firewall" "allow_ssh_admin" {
  name    = "allow-ssh-admin"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["bastion"]
}

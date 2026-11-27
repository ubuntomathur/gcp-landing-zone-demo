# VPC network, subnet and baseline firewall rules for the landing zone.

resource "google_compute_network" "vpc" {
  name                    = "xyz-${var.env}-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "subnet" {
  name          = "xyz-${var.env}-subnet"
  ip_cidr_range = "10.10.0.0/20"
  region        = var.region
  network       = google_compute_network.vpc.id

  secondary_ip_range {
    range_name    = "pods"
    ip_cidr_range = "10.20.0.0/16"
  }
  secondary_ip_range {
    range_name    = "services"
    ip_cidr_range = "10.30.0.0/20"
  }
}

resource "google_compute_firewall" "deny_all_ingress" {
  name    = "xyz-${var.env}-deny-all-ingress"
  network = google_compute_network.vpc.name
  deny {
    protocol = "all"
  }
  direction     = "INGRESS"
  source_ranges = ["0.0.0.0/0"]
  priority      = 65535
}

resource "google_compute_firewall" "allow_internal" {
  name    = "xyz-${var.env}-allow-internal"
  network = google_compute_network.vpc.name
  allow {
    protocol = "tcp"
  }
  allow {
    protocol = "udp"
  }
  allow {
    protocol = "icmp"
  }
  direction     = "INGRESS"
  source_ranges = ["10.10.0.0/20", "10.20.0.0/16"]
  priority      = 1000
}

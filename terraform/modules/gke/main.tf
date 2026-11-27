# Regional GKE cluster with a separately managed node pool.

resource "google_container_cluster" "primary" {
  name     = "xyz-${var.env}-gke"
  location = var.region

  network    = var.network
  subnetwork = var.subnetwork

  remove_default_node_pool = true
  initial_node_count       = 1

  ip_allocation_policy {
    cluster_secondary_range_name  = "pods"
    services_secondary_range_name = "services"
  }

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  release_channel {
    channel = "REGULAR"
  }
}

resource "google_container_node_pool" "primary" {
  name       = "xyz-${var.env}-pool"
  location   = var.region
  cluster    = google_container_cluster.primary.name
  node_count = 2

  node_config {
    machine_type    = "e2-standard-4"
    service_account = var.node_sa
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
    labels = {
      env = var.env
    }
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }
}

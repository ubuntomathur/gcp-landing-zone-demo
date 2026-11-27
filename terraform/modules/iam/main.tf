# Service accounts and least-privilege IAM for the landing zone.

resource "google_service_account" "gke_nodes" {
  account_id   = "xyz-${var.env}-gke-nodes"
  display_name = "GKE node service account (${var.env})"
}

resource "google_project_iam_member" "gke_nodes_log_writer" {
  project = google_service_account.gke_nodes.project
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.gke_nodes.email}"
}

resource "google_project_iam_member" "gke_nodes_metric_writer" {
  project = google_service_account.gke_nodes.project
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.gke_nodes.email}"
}

resource "google_service_account" "platform_admin" {
  account_id   = "xyz-${var.env}-platform"
  display_name = "Platform automation service account (${var.env})"
}

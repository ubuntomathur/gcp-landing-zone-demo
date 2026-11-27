# Regional Cloud Storage bucket for platform artifacts and backups.

resource "google_storage_bucket" "artifacts" {
  name                        = "xyz-${var.env}-artifacts-${var.region}"
  location                    = var.region
  force_destroy               = false
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  lifecycle_rule {
    condition {
      age = 90
    }
    action {
      type = "Delete"
    }
  }
}

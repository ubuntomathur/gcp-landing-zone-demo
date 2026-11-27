output "vpc_name" {
  value = module.network.network_name
}

output "gke_cluster_name" {
  value = module.gke.cluster_name
}

output "artifact_bucket" {
  value = module.storage.bucket_name
}

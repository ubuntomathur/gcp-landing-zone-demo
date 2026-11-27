# GCP Landing Zone - root module
# Wires the four building blocks together: network, IAM, GKE, storage.

module "network" {
  source = "./modules/network"
  env    = var.env
  region = var.region
}

module "iam" {
  source = "./modules/iam"
  env    = var.env
}

module "gke" {
  source     = "./modules/gke"
  env        = var.env
  region     = var.region
  network    = module.network.network_name
  subnetwork = module.network.subnet_name
  node_sa    = module.iam.gke_node_sa_email
}

module "storage" {
  source = "./modules/storage"
  env    = var.env
  region = var.region
}

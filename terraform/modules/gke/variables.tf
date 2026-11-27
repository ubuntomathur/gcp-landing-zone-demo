variable "env" { type = string }
variable "region" { type = string }
variable "network" { type = string }
variable "subnetwork" { type = string }
variable "node_sa" { type = string }
variable "project_id" {
  type    = string
  default = "xyz-company-demo"
}

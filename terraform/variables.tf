variable "project_id" {
  description = "GCP project ID (sample value - replace with your own)"
  type        = string
  default     = "xyz-company-demo"
}

variable "region" {
  description = "Default GCP region"
  type        = string
  default     = "europe-west3"
}

variable "env" {
  description = "Environment name"
  type        = string
  default     = "prod"
}

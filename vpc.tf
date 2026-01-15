resource "google_compute_network" "vpc" {
  name = var.vpc_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name = "app-subnet"
  region = var.region
  network = google_compute_network.vpc.id
  ip_cidr_range = var.subnet_cidr
}
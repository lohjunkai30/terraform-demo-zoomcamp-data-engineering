terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "7.20.0"
    }
  }
}

provider "google" {
  project = "dtc-de-course-487802"
  region  = "asia-southeast1"
  zone    = "asia-southeast1-a"
}

resource "google_storage_bucket" "demo-bucket" {
  name          = "dtc-de-course-487802-terra-bucket"
  location      = "ASIA-SOUTHEAST1"
  force_destroy = true
  uniform_bucket_level_access = true

  lifecycle_rule {
    condition {
      age = 3
    }
    action {
      type = "Delete"
    }
  }

  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "AbortIncompleteMultipartUpload"
    }
  }
}
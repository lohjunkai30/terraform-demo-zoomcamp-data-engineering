variable "project" {
  description = "Project ID"
  default     = "dtc-de-course-487802"
}

variable "zone" {
  description = "Zone"
  default     = "asia-southeast1-a"
}

variable "location" {
  description = "Project Location"
  default     = "asia-southeast1"
}

variable "bq_dataset_name" {
  description = "My BigQuery Dataset Name"
  default     = "demo_dataset69"
}

variable "bq_dataset_description" {
  description = "Description of my BigQuery Dataset"
  default     = "test dataset"
}

variable "gcs_bucket_name" {
  description = "Name of my Bucket"
  default     = "dtc-de-course-487802-terra-bucket"
}

variable "gcs_storage_class" {
  description = "Bucket Storage Class"
  default     = "STANDARD"
}

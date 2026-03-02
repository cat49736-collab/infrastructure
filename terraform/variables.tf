#variable "yc_token" {
#  type        = string
#  description = "Yandex Cloud OAuth token"
#  sensitive   = true
#}

variable "yc_cloud_id" {
  type        = string
  description = "Cloud ID"
}

variable "yc_folder_id" {
  type        = string
  description = "Folder ID"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
}

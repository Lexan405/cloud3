variable "sa_key_file" {
  type        = string
  sensitive   = true
  description = "Путь к authorized_key.json"
}

variable "yc_cloud_id"  { type = string }
variable "yc_folder_id" { type = string }

variable "sa_id" {
  type        = string
  description = "ID сервисного аккаунта (начинается на aje...)"
}

variable "storage_access_key" {
  type        = string
  sensitive   = true
  description = "S3 Access Key"
}

variable "storage_secret_key" {
  type        = string
  sensitive   = true
  description = "S3 Secret Key"
}

variable "bucket_name" {
  type        = string
  description = "Имя бакета Object Storage"
}

variable "image_path" {
  type        = string
  description = "Путь к локальному файлу картинки"
}
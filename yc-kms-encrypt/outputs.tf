output "kms_key_id" {
  description = "ID созданного KMS ключа"
  value       = yandex_kms_symmetric_key.storage_key.id
}

output "bucket_encryption_url" {
  description = "Ссылка на зашифрованный объект"
  value       = "https://storage.yandexcloud.net/${yandex_storage_bucket.main.bucket}/uploads/${basename(var.image_path)}"
}

output "bucket_name" {
  description = "Имя бакета"
  value       = yandex_storage_bucket.main.bucket
}
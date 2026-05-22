# ============================================
# 1. KMS КЛЮЧ ШИФРОВАНИЯ
# ============================================
resource "yandex_kms_symmetric_key" "storage_key" {
  name              = "storage-encryption-key"
  description       = "Симметричный ключ для шифрования бакета"
  default_algorithm = "AES_256"
  
  deletion_protection = false
}

# ============================================
# 2. ПРАВА ДЛЯ СЕРВИСНОГО АККАУНТА
# ============================================
resource "yandex_resourcemanager_folder_iam_member" "sa_kms_encrypt" {
  folder_id = var.yc_folder_id
  role      = "kms.keys.encrypterDecrypter"
  member    = "serviceAccount:${var.sa_id}"
}

# ============================================
# 3. OBJECT STORAGE (БАКЕТ)
# ============================================
resource "yandex_storage_bucket" "main" {
  bucket     = var.bucket_name
  access_key = var.storage_access_key
  secret_key = var.storage_secret_key

  acl = "public-read"

  # Настройка шифрования
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = yandex_kms_symmetric_key.storage_key.id
        sse_algorithm     = "aws:kms"
      }
    }
  }

  # Ждем применения IAM-ролей
  depends_on = [yandex_resourcemanager_folder_iam_member.sa_kms_encrypt]
}


# ============================================
# 4. ЗАГРУЗКА КАРТИНКИ
# ============================================
resource "yandex_storage_object" "image" {
  bucket       = yandex_storage_bucket.main.bucket
  key          = "uploads/${basename(var.image_path)}"
  source       = var.image_path
  access_key   = var.storage_access_key
  secret_key   = var.storage_secret_key
  content_type = "image/png"
}
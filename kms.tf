resource "yandex_kms_symmetric_key" "storage" {
  name              = "clopro-3-storage-key"
  folder_id         = "b1gtg95vvjee8mhbd87k"
  default_algorithm = "AES_256"
}


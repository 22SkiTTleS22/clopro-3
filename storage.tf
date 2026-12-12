resource "yandex_storage_bucket" "images" {
  bucket    = "22skittles22-clopro2-b1gtg95vvjee8mhbd87k"
  folder_id = "b1gtg95vvjee8mhbd87k"

  max_size = 10485760

  anonymous_access_flags {
    read        = true
    list        = false
    config_read = false
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = yandex_kms_symmetric_key.storage.id
        sse_algorithm     = "aws:kms"
      }
    }
  }

}

resource "yandex_storage_object" "picture" {
  bucket       = yandex_storage_bucket.images.bucket
  key          = "picture.png"
  source       = "files/picture.png"
  source_hash  = filemd5("files/picture.png")
  content_type = "image/png"
}

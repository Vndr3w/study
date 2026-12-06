resource "yandex_iam_service_account" "sa" {
  name = "tf-sa"
}

resource "yandex_resourcemanager_folder_iam_member" "editor" {
  folder_id = var.folder_id
  role      = "editor"
  member    = "serviceAccount:${yandex_iam_service_account.sa.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "storage_admin" {
  folder_id = var.folder_id
  role      = "storage.admin"
  member    = "serviceAccount:${yandex_iam_service_account.sa.id}"
}

resource "yandex_iam_service_account_static_access_key" "key" {
  service_account_id = yandex_iam_service_account.sa.id
}

resource "yandex_storage_bucket" "img" {
  access_key = yandex_iam_service_account_static_access_key.key.access_key
  secret_key = yandex_iam_service_account_static_access_key.key.secret_key
  bucket     = "andrew-06122026"
  acl        = "public-read"
  depends_on = [
    yandex_resourcemanager_folder_iam_member.editor,
    yandex_resourcemanager_folder_iam_member.storage_admin
  ]  
}

resource "yandex_storage_object" "pic" {
  access_key = yandex_iam_service_account_static_access_key.key.access_key
  secret_key = yandex_iam_service_account_static_access_key.key.secret_key
  bucket     = yandex_storage_bucket.img.bucket
  key        = "picture.jpg"
  source     = "${path.module}/picture.jpg"
  acl        = "public-read"
  depends_on = [yandex_resourcemanager_folder_iam_member.storage_admin]
}

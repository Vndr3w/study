output "lb_ip" {
  value = one(one(yandex_lb_network_load_balancer.nlb.listener).external_address_spec).address
}

output "image_url" {
  value = "https://${yandex_storage_bucket.img.bucket}.storage.yandexcloud.net/picture.jpg"
}

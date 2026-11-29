data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}

locals {
  cloud_init = templatefile("${path.module}/cloud-init.yaml", {
    user    = var.vm_user
    ssh_key = trimspace(file(pathexpand(var.ssh_public_key_path)))
  })
}

# NAT-инстанс (192.168.10.254, с публичным IP)
resource "yandex_compute_instance" "nat" {
  name        = "nat-instance"
  hostname    = "nat-instance"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = var.nat_image_id
      size     = 10
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.public.id
    ip_address         = var.nat_ip
    nat                = true
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = local.cloud_init
  }
}

# ВМ в публичной подсети с публичным IP
resource "yandex_compute_instance" "public_vm" {
  name        = "public-vm"
  hostname    = "public-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.public.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = local.cloud_init
  }
}

# ВМ в приватной подсети, только внутренний IP
resource "yandex_compute_instance" "private_vm" {
  name        = "private-vm"
  hostname    = "private-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
      type     = "network-ssd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.private.id
    nat                = false
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = local.cloud_init
  }

  depends_on = [yandex_compute_instance.nat]
}

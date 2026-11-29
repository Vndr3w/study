# 1. Пустая VPC
resource "yandex_vpc_network" "vpc" {
  name = "netology-vpc"
}

# 2. Публичная подсеть
resource "yandex_vpc_subnet" "public" {
  name           = "public"
  zone           = var.zone
  network_id     = yandex_vpc_network.vpc.id
  v4_cidr_blocks = [var.public_cidr]
}

# 3. Таблица маршрутизации: весь трафик -> NAT-инстанс
resource "yandex_vpc_route_table" "private_rt" {
  name       = "private-route-table"
  network_id = yandex_vpc_network.vpc.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    next_hop_address   = var.nat_ip
  }
}

# 4. Приватная подсеть с привязанной таблицей маршрутизации
resource "yandex_vpc_subnet" "private" {
  name           = "private"
  zone           = var.zone
  network_id     = yandex_vpc_network.vpc.id
  v4_cidr_blocks = [var.private_cidr]
  route_table_id = yandex_vpc_route_table.private_rt.id
}

# 5. Группа безопасности для всех ВМ
resource "yandex_vpc_security_group" "sg" {
  name       = "netology-sg"
  network_id = yandex_vpc_network.vpc.id

  ingress {
    description    = "SSH из интернета"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description    = "ICMP (ping)"
    protocol       = "ICMP"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description    = "Любой трафик внутри VPC (нужен NAT-инстансу)"
    protocol       = "ANY"
    v4_cidr_blocks = [var.public_cidr, var.private_cidr]
  }

  egress {
    description    = "Весь исходящий трафик"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

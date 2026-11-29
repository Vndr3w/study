variable "sa_key_file" {
  description = "Путь к JSON-ключу сервисного аккаунта"
  type        = string
  default     = "~/.yc/key.json"
}

variable "cloud_id" {
  description = "ID облака (yc config get cloud-id)"
  type        = string
}

variable "folder_id" {
  description = "ID каталога (yc config get folder-id)"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "vm_user" {
  description = "Имя пользователя на ВМ"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH-ключу"
  type        = string
  default     = "~/.ssh/ssh-key-1776007530027.pub"
}

variable "nat_image_id" {
  description = "Образ NAT-инстанса (из задания)"
  type        = string
  default     = "fd80mrhj8fl2oe87o4e1"
}

variable "nat_ip" {
  description = "Внутренний адрес NAT-инстанса"
  type        = string
  default     = "192.168.10.254"
}

variable "public_cidr" {
  type    = string
  default = "192.168.10.0/24"
}

variable "private_cidr" {
  type    = string
  default = "192.168.20.0/24"
}

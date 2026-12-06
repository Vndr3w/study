variable "cloud_id" { 
  type = string 
}

variable "folder_id" {
   type = string 
}

variable "token" {
  type      = string
  sensitive = true
}

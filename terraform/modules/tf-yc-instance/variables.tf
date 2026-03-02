variable "name" {
  type = string
}

variable "zone" {
  type = string
}

variable "platform_id" {
  type    = string
  default = "standard-v1"
}

variable "cores" {
  type    = number
  default = 2
}

variable "memory" {
  type    = number
  default = 2
}

variable "disk_size" {
  type    = number
  default = 10
}

variable "image_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "preemptible" {
  type    = bool
  default = true
}

variable "cloud_init" {
  type = string
}

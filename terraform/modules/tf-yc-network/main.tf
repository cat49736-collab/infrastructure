data "yandex_vpc_network" "default" {
  name = "default"
}

data "yandex_vpc_subnet" "subnets" {
  for_each = var.network_zones
  name     = "default-${each.value}"
}

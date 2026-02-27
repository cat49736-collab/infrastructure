output "network_id" {
  value = data.yandex_vpc_network.default.id
}

output "subnet_ids" {
  value = {
    for zone, subnet in data.yandex_vpc_subnet.subnets :
    zone => subnet.id
  }
}

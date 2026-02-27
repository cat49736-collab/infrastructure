output "instance_external_ip" {
  value = module.instance.external_ip
}

output "network_id" {
  value = module.network.network_id
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

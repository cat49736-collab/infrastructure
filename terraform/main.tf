module "network" {
  source = "./modules/tf-yc-network"

  network_zones = ["ru-central1-a"]
}

module "instance" {
  source = "./modules/tf-yc-instance"

  name       = "chapter7-lesson4-std-ext-028-12"
  zone       = "ru-central1-a"
  image_id   = "fd84lhq77fmk7rffj7g1"
  subnet_id  = module.network.subnet_ids["ru-central1-a"]

  cloud_init = file("${path.module}/cloud-init.yaml")
}

terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = ">= 0.87.0"
    }
  }
}

provider "yandex" {
  cloud_id = "b1g3jddf4nv5e9okle7p"
  folder_id = "b1g4ok5u6n7f4cuijag5"
  zone      = "ru-central1-a"
}

resource "yandex_compute_instance" "vm" {
  name = "chapter5-lesson2-std-ext-028-12"

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd84lhq77fmk7rffj7g1"
      size     = 10
    }
  }

  network_interface {
    subnet_id = "e9bjj7fd2v8743n5v7ff"
    nat       = true
  }

  metadata = {
    user-data = <<-EOF
  #cloud-config
  ssh_pwauth: false

  users:
    - name: ubuntu
      groups: sudo
      shell: /bin/bash
      sudo: ALL=(ALL) NOPASSWD:ALL
      ssh_import_id:
      ssh_authorized_keys:
        - ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC1BA4obazdQeOjHF9VPo26s6QRhFMui3Bb3SUiX5os5D+GnlmsG3DcJAlsZG1kPvzMB+Z1vXXmqw6C4IXIwW9s9Aj55cVGn03LiYhPRCDDMZnvDHENxZ11avByMl+6HPnvkUBpzt+2z2Fjz8G5EqmXGKf4K684Jc8++J0das5N+H8IdutOvDAbgh6mZLtKLDjZso0shYyw2sTy/cA6wbzLb+VgVT0zcIwvBrL5jMpqeWduaBk6pL2tSODmpnT4KlClJ+c15gGLnlDJf6uW06OTulufopVjnuvliIhAVkOSBPFkwOhTDRIlPHht8PG8+V9jhGckEeNLSX5sMY5z4pHkPW3nmLl5ILv+ElESLJ8ocJxRRPCXEm+xHcj0vkd/5USgDexl+ZZrCEWa6VCHZudehg8MXt0FcyUHPgCIS7euwtdyTXvBX3xYbhUN4SPLTf5qUJgxLYGo6zKNfVCWampuFYF+A7vgrnwA6ansTBJF2YmPOEbDc0r1yhupRPiHDDs= student@fhmooiokdunmf30g9ue2

    - name: ansible
      groups: sudo
      shell: /bin/bash
      sudo: ALL=(ALL) NOPASSWD:ALL
      ssh_import_id:
      ssh_authorized_keys:
        - ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC1BA4obazdQeOjHF9VPo26s6QRhFMui3Bb3SUiX5os5D+GnlmsG3DcJAlsZG1kPvzMB+Z1vXXmqw6C4IXIwW9s9Aj55cVGn03LiYhPRCDDMZnvDHENxZ11avByMl+6HPnvkUBpzt+2z2Fjz8G5EqmXGKf4K684Jc8++J0das5N+H8IdutOvDAbgh6mZLtKLDjZso0shYyw2sTy/cA6wbzLb+VgVT0zcIwvBrL5jMpqeWduaBk6pL2tSODmpnT4KlClJ+c15gGLnlDJf6uW06OTulufopVjnuvliIhAVkOSBPFkwOhTDRIlPHht8PG8+V9jhGckEeNLSX5sMY5z4pHkPW3nmLl5ILv+ElESLJ8ocJxRRPCXEm+xHcj0vkd/5USgDexl+ZZrCEWa6VCHZudehg8MXt0FcyUHPgCIS7euwtdyTXvBX3xYbhUN4SPLTf5qUJgxLYGo6zKNfVCWampuFYF+A7vgrnwA6ansTBJF2YmPOEbDc0r1yhupRPiHDDs= student@fhmooiokdunmf30g9ue2

EOF
    # Запасной вариант передачи ключа
    ssh-keys = "ansible:${file("~/.ssh/id_rsa.pub")}"
  }
}

output "external_ip" {
  value = yandex_compute_instance.vm.network_interface.0.nat_ip_address
}

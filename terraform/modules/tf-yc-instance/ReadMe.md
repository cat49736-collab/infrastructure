# tf-yc-instance

## Provider
- yandex >= 0.87.0

## Variables

| Name | Type | Default | Description |
|------|------|---------|------------|
| name | string | - | Instance name |
| zone | string | - | Availability zone |
| platform_id | string | standard-v1 | Platform type |
| cores | number | 2 | CPU cores |
| memory | number | 2 | RAM GB |
| disk_size | number | 10 | Boot disk size |
| image_id | string | - | OS image |
| subnet_id | string | - | Subnet ID |
| preemptible | bool | true | Preemptible VM |
| cloud_init | string | - | Cloud-init config |

## Outputs
- instance_id
- external_ip

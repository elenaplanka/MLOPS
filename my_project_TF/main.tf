terraform {
  #required_providers {
  #  vkcs = {
  #    source  = "vk-cs/vkcs"
  #    version = ">= 0.9.0"
  #  }
  #}
  #required_version = ">= 1.0"

  # State хранится в VK Object Storage (S3-совместимый сервис)
  backend "s3" {
    bucket = "tf-state-mifi"
    key    = "vk_tf/terraform.tfstate"
    region = "ru-msk"
    endpoints = {
      s3 = "https://hb.ru-msk.vkcloud-storage.ru"
    }
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
  }
}

#provider "vkcs" {
#  username    = var.vkcs_username
#  password    = var.vkcs_password
#  project_id  = var.project_id
#  region      = "RegionOne"                            # для региона Москва
#  auth_url    = "https://infra.mail.ru/infra/identity/v3/"
#}

#=========== network ==============
resource "vkcs_networking_network" "test_vpc" {
  name = "nekon"
  sdn  = "sprut"
}

resource "vkcs_networking_subnet" "test_subnet" {
  name       = "test-subnet"
  network_id = vkcs_networking_network.test_vpc.id
  cidr       = "10.2.0.0/16"
}

# Маршрутизатор нужен, чтобы у ВМ был доступ в интернет и работал плавающий IP
resource "vkcs_networking_router" "test_router" {
  name                = "test-router"
  sdn                 = "sprut"
  external_network_id = data.vkcs_networking_network.extnet.id
}

resource "vkcs_networking_router_interface" "test_router_interface" {
  router_id = vkcs_networking_router.test_router.id
  subnet_id = vkcs_networking_subnet.test_subnet.id
}

data "vkcs_networking_network" "extnet" {
  name = "internet" # для SDN Sprut; для Neutron — "ext-net"
}

#=========== security group ==============
resource "vkcs_networking_secgroup" "test_sg" {
  name        = "My security group"
  description = "description for my security group"
  sdn         = "sprut"
}

resource "vkcs_networking_secgroup_rule" "test_sg_http" {
  for_each          = toset(["80", "8080"])
  security_group_id = vkcs_networking_secgroup.test_sg.id
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = each.value
  port_range_max    = each.value
  remote_ip_prefix  = "0.0.0.0/0"
  description       = "rule1 description"
}

resource "vkcs_networking_secgroup_rule" "test_sg_egress" {
  security_group_id = vkcs_networking_secgroup.test_sg.id
  direction         = "egress"
  remote_ip_prefix  = "0.0.0.0/0"
  description       = "rule2 description"
}

#=========== floating ip ==============
#resource "vkcs_networking_floatingip" "test_ip" {
#  pool = data.vkcs_networking_network.extnet.name
#}

#=========== instance ==============
data "vkcs_compute_flavor" "nekon" {
  name = "STD2-2-4" # аналог 2 vCPU / 4 ГБ
}

data "vkcs_images_image" "nekon" {
  visibility = "public"
  default    = true
  properties = {
    mcs_os_distro  = "ubuntu"
    mcs_os_version = "24.04"
  }
}

resource "vkcs_compute_instance" "nekon" {
  name               = "nekon"
  flavor_id          = data.vkcs_compute_flavor.nekon.id
  key_pair           = vkcs_compute_keypair.keypair.name
  security_group_ids = [vkcs_networking_secgroup.test_sg.id]
  availability_zone  = "MS1"
  #user_data          = file("init.sh")

  block_device {
    uuid                  = data.vkcs_images_image.nekon.id
    source_type           = "image"
    destination_type      = "volume"
    volume_type           = "ceph-ssd"
    volume_size           = 10
    boot_index            = 0
    delete_on_termination = true
  }

  network {
    uuid = vkcs_networking_network.test_vpc.id
  }

  depends_on = [
    vkcs_networking_network.test_vpc,
    vkcs_networking_subnet.test_subnet
  ]
}

#resource "vkcs_compute_floatingip_associate" "nekon" {
#  floating_ip = vkcs_networking_floatingip.test_ip.address
#  instance_id = vkcs_compute_instance.nekon.id
#}

#=========== outputs ==============
#output "external_ip" {
#  value = vkcs_networking_floatingip.test_ip.address
#}

resource "vkcs_networking_network" "network_main" {
  name = var.network_name
  sdn  = "sprut"
}

resource "vkcs_networking_subnet" "mysubnet_a" {
  name       = "mysubnet-a"
  network_id = vkcs_networking_network.network_main.id
  cidr       = "10.5.0.0/16"
}

resource "vkcs_networking_subnet" "mysubnet_b" {
  name       = "mysubnet-b"
  network_id = vkcs_networking_network.network_main.id
  cidr       = "10.6.0.0/16"
}

resource "vkcs_networking_subnet" "mysubnet_c" {
  name       = "mysubnet-c"
  network_id = vkcs_networking_network.network_main.id
  cidr       = "10.7.0.0/16"
}

## --- Доступ в интернет (если нужен) ---
#data "vkcs_networking_network" "extnet" {
#  sdn      = "sprut"
#  external = true
#}

data "vkcs_networking_network" "extnet" {
  name = "internet"
}

resource "vkcs_networking_router" "network_main" {
  name                = "${var.network_name}-router"
  sdn                 = "sprut"
  external_network_id = data.vkcs_networking_network.extnet.id
}

resource "vkcs_networking_router_interface" "mysubnet_a" {
  router_id = vkcs_networking_router.network_main.id
  subnet_id = vkcs_networking_subnet.mysubnet_a.id
}

resource "vkcs_networking_router_interface" "mysubnet_b" {
  router_id = vkcs_networking_router.network_main.id
  subnet_id = vkcs_networking_subnet.mysubnet_b.id
}

resource "vkcs_networking_router_interface" "mysubnet_c" {
  router_id = vkcs_networking_router.network_main.id
  subnet_id = vkcs_networking_subnet.mysubnet_c.id
}

output "subnet_ids" {
  value = {
    a = vkcs_networking_subnet.mysubnet_a.id
    b = vkcs_networking_subnet.mysubnet_b.id
    c = vkcs_networking_subnet.mysubnet_c.id
  }
}

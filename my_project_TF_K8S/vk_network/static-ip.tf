# === VK Cloud ===
# Внешняя сеть, из пула которой выделяются плавающие IP
#data "vkcs_networking_network" "extnet" {
#  name = "internet" # для SDN Sprut; для Neutron — "ext-net"
#}
#
## Плавающий IP-адрес для каждого элемента массива external_ips_array
#resource "vkcs_networking_floatingip" "public_addr" {
#  for_each = { for v in local.external_ips_array : v.name => v }
#
#  pool = data.vkcs_networking_network.extnet.name
#}
#
#output "public_ips" {
#  value = { for k, v in vkcs_networking_floatingip.public_addr : k => v.address }
#}

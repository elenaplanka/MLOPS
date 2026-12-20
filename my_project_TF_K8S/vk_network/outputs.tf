# === VK Cloud ===

output "network_id" {
  value = vkcs_networking_network.network_main.id
}

output "sg_internal" {
  value = vkcs_networking_secgroup.internal.id
}

output "sg_k8s_master" {
  value = vkcs_networking_secgroup.k8s_master.id
}

output "sg_k8s_worker" {
  value = vkcs_networking_secgroup.k8s_worker.id
}

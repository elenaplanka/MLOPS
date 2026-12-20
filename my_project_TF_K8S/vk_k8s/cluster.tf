# === VK Cloud ===
# Доступные версии Kubernetes
data "vkcs_kubernetes_clustertemplates" "available" {}

output "k8s_version_list" {
  value = data.vkcs_kubernetes_clustertemplates.available.cluster_templates[*].version
}

# Шаблон кластера нужной версии
data "vkcs_kubernetes_clustertemplate" "k8s" {
  version = var.master_version
}

# Шаблон ВМ для master-узлов
data "vkcs_compute_flavor" "k8s_master" {
  name = var.master_flavor # например "STD3-4-8"
}

resource "vkcs_kubernetes_cluster" "k8s_regional" {
  # Кластер создаётся только после подключения подсети к маршрутизатору
  depends_on = [vkcs_networking_router_interface.main]

  name                = "k8s-regional"
  cluster_type        = "regional"
  cluster_template_id = data.vkcs_kubernetes_clustertemplate.k8s.id
  master_flavor       = data.vkcs_compute_flavor.k8s_master.id
  master_count        = 3

  network_id         = vkcs_networking_network.network_main.id
  subnet_id          = vkcs_networking_subnet.main.id
  availability_zones = ["GZ1", "ME1", "PA2"]

  # Аналог master.public_ip
  floating_ip_enabled = var.master_public_ip

  labels = {
    cluster_node_volume_type = "ceph-ssd" # или "high-iops"
  }
}

# === internal ===
resource "vkcs_networking_secgroup" "internal" {
  name        = "internal"
  description = "Managed by terraform"
  sdn         = "sprut"
}

locals {
  cluster_cidrs = toset(flatten([
    for v in concat(var.subnets["k8s_masters"], var.subnets["k8s_workers"]) : v.cidr
  ]))
}

# Разрешаем трафик между участниками группы (аналог self_security_group)
resource "vkcs_networking_secgroup_rule" "internal_self_ingress" {
  security_group_id = vkcs_networking_secgroup.internal.id
  direction         = "ingress"
  remote_group_id   = vkcs_networking_secgroup.internal.id
  description       = "self"
}

resource "vkcs_networking_secgroup_rule" "internal_self_egress" {
  security_group_id = vkcs_networking_secgroup.internal.id
  direction         = "egress"
  remote_group_id   = vkcs_networking_secgroup.internal.id
  description       = "self"
}

# Разрешаем pod-pod и service-service внутри подсетей кластера
resource "vkcs_networking_secgroup_rule" "internal_subnets_ingress" {
  for_each          = local.cluster_cidrs
  security_group_id = vkcs_networking_secgroup.internal.id
  direction         = "ingress"
  remote_ip_prefix  = each.value
  description       = "Разрешает взаимодействие под-под и сервис-сервис в подсетях кластера"
}

# === k8s-master ===
resource "vkcs_networking_secgroup" "k8s_master" {
  name        = "k8s-master"
  description = "Managed by terraform"
  sdn         = "sprut"
}

resource "vkcs_networking_secgroup_rule" "k8s_master_api" {
  for_each          = toset(var.white_ips_for_master)
  security_group_id = vkcs_networking_secgroup.k8s_master.id
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = each.value
  description       = "access to api k8s"
}

# Проверки балансировщика нагрузки перед API Kubernetes
resource "vkcs_networking_secgroup_rule" "k8s_master_api_lb" {
  security_group_id = vkcs_networking_secgroup.k8s_master.id
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "0.0.0.0/0"
  description       = "access to api k8s from load balancer"
}

# === k8s-worker ===
resource "vkcs_networking_secgroup" "k8s_worker" {
  name        = "k8s-worker"
  description = "Managed by terraform"
  sdn         = "sprut"
}

resource "vkcs_networking_secgroup_rule" "k8s_worker_ingress" {
  security_group_id = vkcs_networking_secgroup.k8s_worker.id
  direction         = "ingress"
  remote_ip_prefix  = "0.0.0.0/0"
  description       = "any connections"
}

resource "vkcs_networking_secgroup_rule" "k8s_worker_egress" {
  security_group_id = vkcs_networking_secgroup.k8s_worker.id
  direction         = "egress"
  remote_ip_prefix  = "0.0.0.0/0"
  description       = "any connections"
}

output "secgroup_ids" {
  value = {
    internal = vkcs_networking_secgroup.internal.id
    master   = vkcs_networking_secgroup.k8s_master.id
    worker   = vkcs_networking_secgroup.k8s_worker.id
  }
}

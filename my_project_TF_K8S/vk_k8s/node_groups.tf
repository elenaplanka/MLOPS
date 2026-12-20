# === VK Cloud ===
# Шаблон ВМ для каждой группы узлов (имя флейвора задаётся в переменных)
data "vkcs_compute_flavor" "workers" {
  for_each = var.node_groups
  name     = each.value.flavor
}

resource "vkcs_kubernetes_node_group" "my_node_groups" {
  for_each = var.node_groups

  name       = each.key
  cluster_id = vkcs_kubernetes_cluster.k8s_regional.id
  flavor_id  = data.vkcs_compute_flavor.workers[each.key].id

  # По умолчанию группа создаётся в зоне кластера;
  # другая зона задаётся здесь
  availability_zones = [each.value.zone]

  node_count          = try(each.value.node_count, 1)
  autoscaling_enabled = try(each.value.autoscaling_enabled, false)
  min_nodes           = try(each.value.min_nodes, null)
  max_nodes           = try(each.value.max_nodes, null)

  dynamic "labels" {
    for_each = try(each.value.labels, {})
    content {
      key   = labels.key
      value = labels.value
    }
  }

  dynamic "taints" {
    for_each = try(each.value.taints, {})
    content {
      key    = taints.key
      value  = taints.value.value
      effect = taints.value.effect
    }
  }
}

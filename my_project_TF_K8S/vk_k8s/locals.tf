# === VK Cloud ===
locals {
  network_output = data.terraform_remote_state.network.outputs

  # В VK Cloud у кластера одна сеть и одна подсеть на все зоны доступности,
  # поэтому раскладка "зона -> подсеть" не требуется
  k8s_subnet_id = local.network_output.k8s_subnet_id

  # Зоны доступности для групп worker-узлов (регион Москва)
  worker_zones = ["GZ1", "ME1", "PA2"]

  # Если группы узлов создаются через for_each — удобно держать map
  worker_zone_map = { for z in local.worker_zones : z => z }
}

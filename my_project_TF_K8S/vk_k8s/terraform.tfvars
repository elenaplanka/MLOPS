#=========== провайдер (VK Cloud) ==============
# Данные берутся на странице «Настройки проекта» → вкладка Terraform
vkcs_username   = "user@example.com"
vkcs_project_id = "<ID проекта>"
vkcs_region     = "RegionOne"
vkcs_auth_url   = "https://infra.mail.ru/infra/identity/v3/"
# Пароль лучше не хранить в файле — задайте через переменную окружения:
#   export TF_VAR_vkcs_password="********"
vkcs_password = "********"

#=========== backend (state) ==============
# Должны совпадать с бэкендом сетевого проекта
network_backet_name = "test-tfstate"
network_state_key   = "network.tfstate"

#=========== cluster ==============
cluster_name        = "cluster"
cluster_type        = "regional" # regional — master-узлы в трёх зонах, standard — в одной
master_version      = "1.31"     # доступные версии: terraform output k8s-version-list
master_flavor       = "STD3-4-8" # имя флейвора из `openstack flavor list`
master_count        = 3          # regional: 3 или 5; standard: 1, 3 или 5
availability_zones  = ["GZ1", "ME1", "PA2"]
floating_ip_enabled = true

#=========== worker-группы ==============
node_groups = {
  workers = {
    flavor     = "STD2-2-4"
    zone       = "ME1"
    node_count = 2
    labels     = { env = "test", disktype = "ssd" }
    taints     = {}
  }
}

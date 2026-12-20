# === VK Cloud ===
# Информация о существующей виртуальной сети
#data "vkcs_networking_network" "network" {
#  name = "mynet"
#}

# Чтение state сетевого проекта из VK Object Storage
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    endpoint                    = "https://hb.ru-msk.vkcloud-storage.ru"
    bucket                      = var.network_backet_name
    key                         = var.network_state_key
    region                      = "ru-msk"
    skip_region_validation      = true
    skip_credentials_validation = true
  }
}

# Удобный доступ к outputs сетевого проекта
#locals {
#  network_output = data.terraform_remote_state.network.outputs
#}

# === VK Cloud ===

#=========== провайдер ==============
variable "vkcs_username" {
  description = "Имя пользователя VK Cloud"
  type        = string
}

variable "vkcs_password" {
  description = "Пароль пользователя VK Cloud"
  type        = string
  sensitive   = true
}

#variable "vkcs_project_id" {
#  description = "ID проекта (Project ID со страницы «Настройки проекта»)"
#  type        = string
#}

variable "vkcs_region" {
  description = "Регион: RegionOne (Москва) или kz (Казахстан)"
  type        = string
  default     = "RegionOne"
}

variable "vkcs_auth_url" {
  description = "Адрес Keystone"
  type        = string
  default     = "https://infra.mail.ru/infra/identity/v3/"
}

#=========== backend (state сетевого проекта) ==============
variable "network_backet_name" {
  description = "Бакет VK Object Storage, в котором хранится state сетевого проекта"
  type        = string
}

variable "network_state_key" {
  description = "Ключ объекта с state сетевого проекта в бакете"
  type        = string
}

#=========== cluster ==============
variable "cluster_ml_mifi" {
  description = "Имя кластера Kubernetes"
  type        = string
  default     = "cluster"
}

variable "cluster_type" {
  description = "Тип кластера: standard (master в одной зоне) или regional (master в трёх зонах)"
  type        = string
  default     = "regional"

  validation {
    condition     = contains(["standard", "regional"], var.cluster_type)
    error_message = "Допустимые значения: standard или regional."
  }
}

variable "master_version" {
  description = "Версия Kubernetes из списка доступных шаблонов кластера"
  type        = string
  default     = "1.31"
}

variable "master_flavor" {
  description = "Имя шаблона ВМ для master-узлов (например, STD3-4-8)"
  type        = string
  default     = "STD3-4-8"
}

variable "master_count" {
  description = "Количество master-узлов: regional — 3 или 5, standard — 1, 3 или 5"
  type        = number
  default     = 3

  validation {
    condition     = contains([1, 3, 5], var.master_count)
    error_message = "Количество master-узлов должно быть 1, 3 или 5."
  }
}

variable "availability_zones" {
  description = "Зоны доступности кластера (для региона Москва: GZ1, ME1, PA2)"
  type        = list(string)
  default     = ["GZ1", "ME1", "PA2"]
}

variable "floating_ip_enabled" {
  description = "Назначить ли кластеру внешний IP-адрес"
  type        = bool
  default     = true
}

#=========== worker-группы ==============
variable "node_groups" {
  description = "Группы worker-узлов: имя группы -> настройки"
  type = map(object({
    flavor              = string
    zone                = optional(string)
    node_count          = optional(number, 1)
    autoscaling_enabled = optional(bool, false)
    min_nodes           = optional(number)
    max_nodes           = optional(number)
    labels              = optional(map(string), {})
    taints = optional(map(object({
      value  = string
      effect = string
    })), {})
  }))
  default = {}
}

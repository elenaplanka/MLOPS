variable "subnets" {
  type = map(list(object({
    name = string
    cidr = list(string)
  })))
  default = {
    "k8s_masters" = [
      { name = "k8s_master_zone_a", cidr = ["10.0.1.0/28"] },
      { name = "k8s_master_zone_b", cidr = ["10.0.2.0/28"] },
      { name = "k8s_master_zone_c", cidr = ["10.0.3.0/28"] }
    ],
    "k8s_workers" = [
      { name = "k8s_worker_zone_a", cidr = ["10.0.4.0/28"] },
      { name = "k8s_worker_zone_b", cidr = ["10.0.5.0/28"] },
      { name = "k8s_worker_zone_c", cidr = ["10.0.6.0/28"] }
    ]
  }
}

variable "external_static_ips" {
  type = map(list(object({
    name = string
  })))
  default = {}
}

variable "vkcs_username" {
  type      = string
  sensitive = true
}

variable "vkcs_password" {
  type      = string
  sensitive = true
}

variable "network_name" {
  type    = string
  default = "k8s-network"
}

variable "white_ips_for_master" {
  type    = list(string)
  default = []
}

# === VK Cloud ===

#=========== subnets ==============
subnets = {
  "k8s_masters" = [
    { name = "k8s_master_a", cidr = ["10.0.1.0/28"] },
    { name = "k8s_master_b", cidr = ["10.0.2.0/28"] },
    { name = "k8s_master_c", cidr = ["10.0.3.0/28"] }
  ],
  "k8s_workers" = [
    { name = "k8s_worker_a", cidr = ["10.0.4.0/28"] },
    { name = "k8s_worker_b", cidr = ["10.0.5.0/28"] },
    { name = "k8s_worker_c", cidr = ["10.0.6.0/28"] }
  ]
}

#=========== provider ==============
#vkcs_username = "*********"
#vkcs_password = "********"
#project_id    = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
#network_name = "k8s-net"

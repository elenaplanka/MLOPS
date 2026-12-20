terraform {
  required_providers {
    vkcs = {
      source = "vk-cs/vkcs"
    }
  }
}

provider "vkcs" {
  username   = var.vkcs_username
  password   = var.vkcs_password
  project_id = "1f8efae11b5e41afbe964c2d1d9afff6"
  region     = "RegionOne"
  auth_url   = "https://infra.mail.ru/infra/identity/v3/"
}

# === VK Cloud ===
terraform {
  required_providers {
    vkcs = {
      source = "vk-cs/vkcs"
    }
  }

  # State хранится в VK Object Storage (S3-совместимый сервис)
  backend "s3" {
    bucket = "tf-state-mifi-net"
    key    = "vk_tf/terraform.tfstate"
    region = "ru-msk"
    endpoints = {
      s3 = "https://hb.ru-msk.vkcloud-storage.ru"
    }
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
  }
}

provider "vkcs" {
  username   = var.vkcs_username
  password   = var.vkcs_password
  project_id = "1f8efae11b5e41afbe964c2d1d9afff6"
  region     = "RegionOne"
  auth_url   = "https://infra.mail.ru/infra/identity/v3/"
}






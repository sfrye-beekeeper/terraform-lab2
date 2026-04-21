module "my_resource_group" {
  source   = "Azure/avm-res-resources-resourcegroup/azurerm"
  version  = "0.2.2"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "my_virtual_network" {
  source           = "Azure/avm-res-network-virtualnetwork/azurerm"
  version          = "0.17.1"
  location         = var.location
  name             = var.virtual_network.name
  parent_id        = module.my_resource_group.resource_id
  address_space    = var.virtual_network.address_space
  enable_telemetry = true
  tags             = var.tags
}

module "vn_subnet" {
  source           = "Azure/avm-res-network-virtualnetwork/azurerm//modules/subnet"
  version          = "0.17.1"
  name             = var.vn_subnet.name
  parent_id        = module.my_virtual_network.resource_id
  address_prefixes = var.vn_subnet.address_prefixes
}

module "private_dns_zone" {
  source  = "Azure/avm-res-network-privatednszone/azurerm"
  version = "0.4.0"

  domain_name = "privatelink.blob.core.windows.net"
  parent_id   = module.my_resource_group.resource_id
  virtual_network_links = {
    vnetlink1 = {
      name   = "storage-account"
      vnetid = module.my_virtual_network.resource_id
    }
  }
}

locals {
  storage_account_name = substr(
    lower("st12${random_string.storage.result}"),
    0,
    24
  )
}

resource "random_string" "storage" {
  length  = 6
  upper   = false
  lower   = true
  numeric = true
  special = false
}


module "storage_account" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "0.6.8"

  name                = local.storage_account_name
  location            = var.location
  resource_group_name = module.my_resource_group.name

  containers = {
    demo = {
      name = "demo"
    }
  }

  private_endpoints = {
    primary = {
      private_dns_zone_resource_ids = [
        module.private_dns_zone.resource_id
      ]
      subnet_resource_id = module.vn_subnet.resource_id
      subresource_name   = "blob"
    }
  }
}

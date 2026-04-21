module "my_resource_group" {
  source   = "Azure/avm-res-resources-resourcegroup/azurerm"
  version  = "0.2.2"
  name     = var.resource_group_name
  location = var.location
}

module "my_virtual_network" {
  source           = "Azure/avm-res-network-virtualnetwork/azurerm"
  version          = "0.17.1"
  location         = var.location
  name             = var.virtual_network.name
  parent_id        = module.my_resource_group.resource_id
  address_space    = var.virtual_network.address_space
  enable_telemetry = true
}

module "vn_subnet" {
  source           = "Azure/avm-res-network-virtualnetwork/azurerm//modules/subnet"
  version          = "0.17.1"
  name             = var.vn_subnet.name
  parent_id        = module.my_virtual_network.resource_id
  address_prefixes = var.vn_subnet.address_prefixes
}
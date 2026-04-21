module "my_resource_group" {
  source   = "Azure/avm-res-resources-resourcegroup/azurerm"
  version  = "0.2.2"
  name     = var.resource_group_name
  location = var.location
}



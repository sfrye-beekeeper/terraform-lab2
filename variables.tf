variable "location" {
  type    = string
  default = null
}

variable "resource_group_name" {
  type    = string
  default = null
}

variable "virtual_network" {
    description = "Configuration for the virtual network"
    type = object({
    name          = string
    address_space = list(string)
    })
}


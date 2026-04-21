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

variable "vn_subnet" {
  type = object({
    name             = string
    address_prefixes = list(string)
  })
}

variable "tags" {
  type = map(string)
}

resource_group_name = "rg-demo-dev-swedencentral-001"

location = "swedencentral"

virtual_network = {
  address_space = ["10.0.0.0/16"]
name = "dev-1" }


vn_subnet = { name = "VN_subnet"
address_prefixes = ["10.0.0.0/24"] }

tags = {
  "environment" = "lab",
  "owner"       = "AVMUser_JSF"
}

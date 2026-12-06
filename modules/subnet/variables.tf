variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the subnet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the virtual network containing the subnet"
  type        = string
}

variable "address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}
variable "name" {
  description = "Network interface name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of the subnet"
  type        = string
}

variable "public_ip_address_id" {
  description = "Resource ID of the public IP"
  type        = string
}

variable "network_security_group_id" {
  description = "Resource ID of the network security group"
  type        = string
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}

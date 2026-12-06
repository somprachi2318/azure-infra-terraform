variable "vm_name" {
  description = "Virtual machine name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "network_interface_id" {
  description = "Resource ID of the network interface"
  type        = string
}

variable "vm_size" {
  description = "Azure virtual machine size"
  type        = string
}

variable "zone" {
  description = "Availability zone for the virtual machine"
  type        = string
  default     = null
}

variable "admin_username" {
  description = "Windows administrator username"
  type        = string
}

variable "admin_password" {
  description = "Windows administrator password"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags to apply to virtual machine resources"
  type        = map(string)
  default     = {}
}

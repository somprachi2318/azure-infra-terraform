variable "rg_name" {
  description = "Azure resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "vnet_address_space" {
  description = "VNet address space"
  type        = list(string)
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefix" {
  description = "Subnet CIDR"
  type        = list(string)
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
}

variable "vm_name" {
  description = "Windows virtual machine name"
  type        = string
  default     = "vm-windows-dev"
}

variable "vm_size" {
  description = "Azure virtual machine size"
  type        = string
  default     = "Standard_D2lds_v6"
}

variable "vm_zone" {
  description = "Availability zone for the virtual machine"
  type        = string
  default     = "3"
}

variable "admin_username" {
  description = "Administrator username for the Windows virtual machine"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "Administrator password for the Windows virtual machine"
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.admin_password) >= 12
    error_message = "The administrator password must be at least 12 characters long."
  }
}

variable "allowed_rdp_cidrs" {
  description = "IPv4 CIDR ranges allowed to connect to RDP port 3389"
  type        = list(string)
  default     = []
}
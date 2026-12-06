output "resource_group_name" {
  value = module.resource_group.resource_group_name
}

output "resource_group_id" {
  value = module.resource_group.resource_group_id
}

output "resource_group_location" {
  value = module.resource_group.resource_group_location
}

output "vnet_name" {
  description = "Virtual network name"
  value       = module.vnet.vnet_name
}

output "vnet_id" {
  description = "Virtual network resource ID"
  value       = module.vnet.vnet_id
}

output "subnet_name" {
  description = "Subnet name"
  value       = module.subnet.subnet_name
}

output "subnet_id" {
  description = "Subnet resource ID"
  value       = module.subnet.subnet_id
}

output "vm_id" {
  description = "Virtual machine resource ID"
  value       = module.vm.vm_id
}

output "vm_public_ip" {
  description = "Public IP address of the virtual machine"
  value       = module.public_ip.public_ip_address
}
output "vm_id" {
  description = "Resource ID of the virtual machine"
  value       = azurerm_windows_virtual_machine.vm.id
}

output "private_ip_address" {
  description = "Private IP address of the virtual machine"
  value       = azurerm_windows_virtual_machine.vm.private_ip_address
}

output "public_ip_address" {
  description = "Public IP address assigned to the virtual machine"
  value       = azurerm_windows_virtual_machine.vm.public_ip_address
}

output "nic_id" {
  description = "Resource ID of the network interface"
  value       = azurerm_network_interface.this.id
}

output "private_ip_address" {
  description = "Private IP address of the network interface"
  value       = azurerm_network_interface.this.private_ip_address
}

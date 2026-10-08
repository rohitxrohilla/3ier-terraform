output "vm_id" {
  description = "ID of the virtual machine"
  value       = azurerm_linux_virtual_machine.main.id
}

output "nic_id" {
  description = "ID of the network interface"
  value       = azurerm_network_interface.main.id
}

output "private_ip" {
  description = "Private IP address of the VM"
  value       = azurerm_network_interface.main.private_ip_address
}

output "public_ip" {
  description = "Public IP address of the VM, if enabled"
  value       = var.enable_public_ip ? azurerm_public_ip.main[0].ip_address : null
}
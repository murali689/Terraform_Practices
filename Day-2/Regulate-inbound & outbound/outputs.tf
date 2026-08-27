output "resource_group_name" {
  description = "Resource group name"
  value       = azurerm_resource_group.rg.name
}

output "vm_name" {
  description = "Virtual machine name"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "public_ip" {
  description = "VM public IP"
  value       = azurerm_public_ip.pip.ip_address
}

output "private_ip" {
  description = "VM private IP"
  value       = azurerm_network_interface.nic.private_ip_address
}

output "nsg_name" {
  description = "Network Security Group name"
  value       = azurerm_network_security_group.nsg.name
}
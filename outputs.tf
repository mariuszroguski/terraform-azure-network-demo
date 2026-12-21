output "resource_group_name" {
  description = "Name of the deployed resource group"
  value       = azurerm_resource_group.network_demo.name
}

output "virtual_network_id" {
  description = "Resource ID of the deployed virtual network"
  value       = azurerm_virtual_network.network_demo.id
}

output "management_subnet_id" {
  description = "Resource ID of the management subnet"
  value       = azurerm_subnet.management.id
}

output "application_subnet_id" {
  description = "Resource ID of the application subnet"
  value       = azurerm_subnet.application.id
}

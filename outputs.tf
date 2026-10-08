output "resource_group_name" {
  description = "Resource group name"
  value       = azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Resource group location"
  value       = azurerm_resource_group.main.location
}

output "environment" {
  description = "Current Terraform workspace/environment"
  value       = local.environment
}


output "web_private_ip" {
  description = "Private IP of web VM"
  value       = module.web_vm.private_ip
}

output "web_public_ip" {
  description = "Public IP of web VM"
  value       = module.web_vm.public_ip
}

output "app_private_ip" {
  description = "Private IP of app VM"
  value       = module.app_vm.private_ip
}

output "db_private_ip" {
  description = "Private IP of database VM"
  value       = module.db_vm.private_ip
}
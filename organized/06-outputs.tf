output "resource_group_name" {
  description = "Nombre del resource group de stage."
  value       = azurerm_resource_group.res-0.name
}

output "api_management_name" {
  description = "Nombre de la instancia de API Management."
  value       = azurerm_api_management.res-1.name
}

output "api_gateway_url" {
  description = "URL publica del gateway de API Management."
  value       = azurerm_api_management.res-1.gateway_url
}

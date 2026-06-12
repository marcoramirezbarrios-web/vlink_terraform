/*
  Infraestructura base / recursos principales
*/

resource "azurerm_resource_group" "res-0" {
  name     = local.resource_group_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_api_management" "res-1" {
  name                          = local.apim_name
  location                      = azurerm_resource_group.res-0.location
  resource_group_name           = azurerm_resource_group.res-0.name
  publisher_name                = var.publisher_name
  publisher_email               = var.publisher_email
  sku_name                      = var.apim_sku_name
  public_network_access_enabled = true
  tags                          = local.common_tags
}

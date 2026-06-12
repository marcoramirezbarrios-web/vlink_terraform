/*
  Definiciones de APIs de APIM
*/

resource "azurerm_api_management_api" "res-2" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = ""
  display_name          = "Echo API"
  name                  = "echo-api"
  path                  = "echo"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = "https://echo.playground.azure-api.net/api"
  subscription_required = true
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-12" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink ATS"
  display_name          = "VoyceLink ATS API"
  name                  = "voycelink-ats-api"
  path                  = "ats"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-116" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink Auth"
  display_name          = "VoyceLink Auth API"
  name                  = "voycelink-authentication-api"
  path                  = "iam"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-138" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink Call Center"
  display_name          = "VoyceLink Call Center API"
  name                  = "voycelink-call-center-api"
  path                  = "call-center"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-276" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink CRM"
  display_name          = "VoyceLink CRM API"
  name                  = "voycelink-crm-api"
  path                  = "crm"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-348" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink HRM"
  display_name          = "VoyceLink HRM API"
  name                  = "voycelink-human-resources-api"
  path                  = "hrm"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-562" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink Payroll"
  display_name          = "VoyceLink Payroll Tenant API"
  name                  = "voycelink-payroll-api"
  path                  = "payroll"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-636" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink QA"
  display_name          = "VoyceLink QA API"
  name                  = "voycelink-stage-api"
  path                  = "qa"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-658" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink Sales"
  display_name          = "VoyceLink Sales API"
  name                  = "voycelink-sales-api"
  path                  = "sales"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}

resource "azurerm_api_management_api" "res-664" {
  api_management_name   = azurerm_api_management.res-1.name
  api_type              = "http"
  description           = "API documentation for VoyceLink Tenants"
  display_name          = "VoyceLink Tenants API"
  name                  = "voycelink-tenants-api"
  path                  = "tenants"
  protocols             = ["https"]
  resource_group_name   = azurerm_resource_group.res-0.name
  revision              = "1"
  service_url           = var.backend_service_url
  subscription_required = false
  subscription_key_parameter_names {
    header = "Ocp-Apim-Subscription-Key"
    query  = "subscription-key"
  }
  depends_on = [
    azurerm_api_management.res-1,
  ]
}


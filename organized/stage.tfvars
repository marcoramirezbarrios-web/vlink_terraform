project_name        = "voycelink"
environment         = "stage"
location            = "centralus"
location_short_name = "cus"

publisher_name  = "Voycelink"
publisher_email = "development@voycelink.com"
apim_sku_name   = "Developer_1"

# Reemplazar por el backend real de stage antes del primer apply.
backend_service_url = "https://voycelink-core-qa-cus-app-g6g9akbmdmcubkbe.centralus-01.azurewebsites.net"

tags = {
  cost_center = "development"
}

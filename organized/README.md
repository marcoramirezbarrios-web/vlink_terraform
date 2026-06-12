# Infraestructura de stage

Esta carpeta administra el resource group, API Management y las APIs de
Voycelink para el entorno `stage`.

## Requisitos

- Terraform `>= 1.8`
- Azure CLI con una sesion iniciada
- Una suscripcion de Azure seleccionada

## Uso

```bash
az login
az account set --subscription "<subscription-id>"

terraform init
terraform fmt -recursive
terraform validate
terraform plan -var-file="stage.tfvars" -out="stage.tfplan"
terraform apply "stage.tfplan"
```

Revisa `backend_service_url` en `stage.tfvars`: la exportacion original apunta
a un App Service cuyo nombre contiene `qa`.

## Organizacion

- `00-*`: proveedor, variables y convenciones de nombres.
- `01-*`: infraestructura base.
- `02-*`: definiciones de APIs.
- `03-*`: operaciones y politicas.
- `04-*`: etiquetas de operaciones.
- `05-*`: schemas de APIM.
- `06-*`: outputs del despliegue.

Los nombres internos `res-*` se conservan para evitar cambios de direccion en
un estado Terraform existente.

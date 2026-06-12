variable "project_name" {
  description = "Nombre corto del proyecto usado para construir los nombres de Azure."
  type        = string
  default     = "voycelink"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name solo puede contener letras minusculas, numeros y guiones."
  }
}

variable "environment" {
  description = "Entorno que sera desplegado."
  type        = string
  default     = "stage"

  validation {
    condition     = var.environment == "stage"
    error_message = "Esta configuracion esta preparada exclusivamente para el entorno stage."
  }
}

variable "location" {
  description = "Region de Azure donde se crean los recursos."
  type        = string
  default     = "centralus"
}

variable "location_short_name" {
  description = "Abreviatura de la region usada en los nombres de recursos."
  type        = string
  default     = "cus"
}

variable "publisher_name" {
  description = "Nombre del publicador mostrado por API Management."
  type        = string
  default     = "Voycelink"
}

variable "publisher_email" {
  description = "Correo del publicador requerido por API Management."
  type        = string

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.publisher_email))
    error_message = "publisher_email debe ser una direccion de correo valida."
  }
}

variable "apim_sku_name" {
  description = "SKU y capacidad de API Management, por ejemplo Developer_1."
  type        = string
  default     = "Developer_1"
}

variable "backend_service_url" {
  description = "URL base HTTPS del backend consumido por las APIs de Voycelink."
  type        = string

  validation {
    condition     = can(regex("^https://", var.backend_service_url))
    error_message = "backend_service_url debe comenzar con https://."
  }
}

variable "tags" {
  description = "Etiquetas adicionales aplicadas a los recursos que las admiten."
  type        = map(string)
  default     = {}
}

locals {
  resource_group_name = "${var.project_name}-${var.environment}"
  apim_name           = "${var.project_name}-${var.environment}-${var.location_short_name}-apim"

  common_tags = merge(
    {
      environment = var.environment
      managed_by  = "terraform"
      project     = var.project_name
    },
    var.tags
  )
}

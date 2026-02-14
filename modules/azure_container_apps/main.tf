

resource "azurerm_container_app" "container_app" {
  name                         = var.container_app_name
  container_app_environment_id = var.container_app_environment_name
  resource_group_name          = var.resource_group_name
  revision_mode                = "Single"

  template {
    container {
      name   = "examplecontainerapp"
      image  = "mcr.microsoft.com/k8se/quickstart:latest"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }
}
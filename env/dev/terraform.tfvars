resource_groups = {
  "rg1" = {
    name     = "dev-csx-app-resource-group"
    location = "eastus"
    tags     = {
      environment = "dev"
    }
  }
}

azure_container_app = {
  "env1" = {
    name                = "dev-csx-app-environment"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"

  }
}

application_insights = {
  "app_inst1" = {
    name                = "dev-csx-app-insights"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
  }
}

azure_monitors = {
  "monitor1" = {
    name                = "dev-csx-azure-monitor"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
  }
}

log_analytics_workspaces = {
  "law1" = {
    name                = "dev-csx-law"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
  }
}

grafanas = {
  "grafana1" = {
    name                = "dev-csx-grafana"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
  }
}

acrs = {
  "acr1" = {
    name                = "devcsxacr"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
  }
}

application_gateways = {
  "appgw1" = {
    name                = "dev-csx-app-gateway"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
  }
}


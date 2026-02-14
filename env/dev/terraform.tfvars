resource_groups = {
  "rg1" = {
    name     = "dev-csx-app-resource-group"
    location = "eastus"
    tags = {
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

azure_container_apps_env = {
  "container_app_env1" = {
    name                = "dev-csx-container-apps-env"
    location            = "eastus"
    resource_group_name = "dev-csx-app-resource-group"
    workspace_key       = "law1"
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
  appgw1 = {
    name                = "dev-csx-app-gateway"
    location            = "Central India"
    resource_group_name = "dev-csx-app-resource-group"

    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "port80"
    listener_name                  = "listener"

    http_setting_name             = "http-setting"
    backend_address_pool_name     = "backend-pool"
    gateway_ip_configuration_name = "gateway-ip-config"
    request_routing_rule_name     = "routing-rule"

    # App Gateway infra
    subnet_id            = module.subnets["subnet1"].id
    public_ip_address_id = module.public_ips["pip1"].id

    # 🔥 Container App FQDN
    backend_fqdn = module.azure_container_apps["app1"].latest_revision_fqdn
  }
}


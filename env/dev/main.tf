module "rgs" {
  source   = "../../modules/resource_group"
  for_each = var.resource_groups

  resource_group_name = each.value.name
  location            = each.value.location
  tags                = each.value.tags
}

module "application_insights" {
  source     = "../../modules/application_insight"
  depends_on = [module.rgs]
  for_each   = var.application_insights

  application_insights_name = each.value.name
  location                  = each.value.location
  resource_group_name       = each.value.resource_group_name
}

module "azure_monitor" {
  depends_on = [module.rgs]
  source     = "../../modules/azure_monitor"
  for_each   = var.azure_monitors

  azure_monitor_name  = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

module "log_analytics_workspace" {

  depends_on = [module.rgs]
  source     = "../../modules/log_analytics_workspace"
  for_each   = var.log_analytics_workspaces

  workspace_name      = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

module "grafana" {
  source     = "../../modules/grafana"
  for_each   = var.grafanas
  depends_on = [module.rgs]

  grafana_name        = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

module "azure_container_apps" {
  source                         = "../../modules/azure_container_apps"
  depends_on                     = [module.rgs, module.azure_container_apps_env]
  for_each                       = var.azure_container_app
  container_app_name             = each.value.name
  location                       = each.value.location
  resource_group_name            = each.value.resource_group_name
  container_app_environment_name = each.value.container_app_environment_name
  container_app_environment_id   = module.azure_container_apps_env[each.value.env_key].id
}

module "azure_container_apps_env" {
  source                         = "../../modules/azure_container_apps_env"
  depends_on                     = [module.rgs]
  for_each                       = var.azure_container_apps_env
  container_app_environment_name = each.value.name
  location                       = each.value.location
  resource_group_name            = each.value.resource_group_name
  log_analytics_workspace_id     = module.log_analytics_workspace[each.value.workspace_key].id
}

module "acr" {
  source     = "../../modules/acr"
  depends_on = [module.rgs]
  for_each   = var.acrs

  acr_name            = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

module "application_gateway" {
  source     = "../../modules/application_gateway"
  depends_on = [module.rgs]
  for_each   = var.application_gateways

  application_gateway_name = each.value.name
  location                 = each.value.location
  resource_group_name      = each.value.resource_group_name

  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name
  frontend_port_name             = each.value.frontend_port_name
  listener_name                  = each.value.listener_name

  http_setting_name             = each.value.http_setting_name
  backend_address_pool_name     = each.value.backend_address_pool_name
  gateway_ip_configuration_name = each.value.gateway_ip_configuration_name
  request_routing_rule_name     = each.value.request_routing_rule_name



  # 🔥 Container Apps Integration
  # backend_fqdn = each.value.backend_fqdn
}
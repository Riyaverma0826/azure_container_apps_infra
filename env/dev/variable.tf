variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
    tags     = map(string)
  }))
}

variable "azure_container_app" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

  }))
}

variable "azure_container_apps_env" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

  }))
}

variable "application_insights" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "azure_monitors" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "log_analytics_workspaces" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "grafanas" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "acrs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "application_gateways" {
  type = map(object({
    name                           = string
    location                       = string
    resource_group_name            = string
    frontend_ip_configuration_name = string
    frontend_port_name             = string
    listener_name                  = string
  }))
}


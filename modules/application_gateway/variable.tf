variable "application_gateway_name" {
  description = "The name of the Application Gateway instance."
  type        = string
}

variable "location" {
  description = "The location of the Application Gateway instance."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Application Gateway instance."
  type        = string
}

variable "gateway_ip_configuration_name" {
  description = "The name of the frontend IP configuration for the Application Gateway instance."
  type        = string
}

variable "frontend_port_name" {
  description = "The name of the frontend port for the Application Gateway instance."
  type        = string
}

variable "frontend_ip_configuration_name" {
  description = "The name of the frontend IP configuration for the Application Gateway instance."
  type        = string
}



variable "backend_address_pool_name" {
  description = "The name of the backend address pool for the Application Gateway instance."
  type        = string
}

variable "http_setting_name" {
  description = "The name of the HTTP setting for the Application Gateway instance."
  type        = string
}

variable "listener_name" {
  description = "The name of the HTTP listener for the Application Gateway instance."
  type        = string
}

variable "request_routing_rule_name" {
  description = "The name of the request routing rule for the Application Gateway instance."
  type        = string
}

variable "container_app_environment_name" {
  description = "The name of the Azure Container Apps Environment."
  type        = string
}

variable "location" {
  description = "The location of the Azure Container Apps Environment."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace to link with the Azure Container Apps Environment."
  type        = string
}
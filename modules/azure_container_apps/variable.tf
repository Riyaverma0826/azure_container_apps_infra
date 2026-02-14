variable "container_app_environment_name" {
  description = "The name of the Azure Container App Environment."
  type        = string
}

variable "container_app_name" {
  description = "The name of the Azure Container App."
  type        = string
}

variable "location" {
  description = "The location of the Azure Container App Environment."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Azure Container App Environment."
  type        = string
}

variable "container_app_environment_id" {
  description = "The ID of the Azure Container App Environment to link with the Azure Container App."
  type        = string
}
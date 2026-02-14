variable "azure_monitor_name" {
  description = "The name of the Azure Monitor Workspace."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Azure Monitor Workspace."
  type        = string
}

variable "location" {
  description = "The location of the Azure Monitor Workspace."
  type        = string
}
variable "application_insights_name" {
  description = "The name of the Application Insights instance."
  type        = string
}

variable "location" {
  description = "The location of the Application Insights instance."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Application Insights instance."
  type        = string
}
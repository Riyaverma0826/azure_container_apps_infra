variable "location" {
  description = "The location of the Grafana instance."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Grafana instance."
  type        = string
}

variable "grafana_name" {
  description = "The name of the Grafana instance."
  type        = string
}
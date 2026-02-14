
resource "azurerm_monitor_workspace" "azure_monitor" {
  name                = var.azure_monitor_name
resource_group_name = var.resource_group_name
  location            = var.location
  tags = {
    key = "value"
  }
}
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.60.0"
    }
  }
}

provider "azurerm" {
  features {
  }
  subscription_id = "86435d4d-556b-4d8e-bca6-1128180be503"
}
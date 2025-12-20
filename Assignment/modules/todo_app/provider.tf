terraform {


  backend "azurerm" {
    container_name = "rajescontainer"
    key = "rajesh.tfstate"
    storage_account_name = "rajesstg"
    resource_group_name = "rajesh1912"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.32.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "135c8cc3-c5aa-4358-9e11-f2056457e4a5"
}
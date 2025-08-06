


resource "azurerm_mssql_server" "example" {
  name                         = var.sql_server_name
  resource_group_name          = var.resource_group
  location                     = var.location
  administrator_login          = var.username
  administrator_login_password = var.password
  version = "12.0"

  
  }



data "azurerm_mssql_server" "server" {
  name                = var.servername
  resource_group_name = var.resource_group
}

resource "azurerm_mssql_database" "database" {
  name         = var.databasename
  server_id    = data.azurerm_mssql_server.server.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "S0"
  

  
}
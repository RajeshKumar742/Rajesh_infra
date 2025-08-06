data "azurerm_public_ip" "publicip" {
  name                = var.frontendip
  resource_group_name = var.resource_group_name
}
data "azurerm_subnet" "fsubnet" {
  name                 = var.fsubnet
  virtual_network_name = var.vnetname
  resource_group_name  = var.resource_group_name
}

data "azurerm_key_vault" "datakeyvault" {
  name                = "rajeshkatijori"
  resource_group_name = "resource_group1"
}
data "azurerm_key_vault_secret" "username" {
  name         = "username"
  key_vault_id = data.azurerm_key_vault.datakeyvault.id
}
data "azurerm_key_vault_secret" "password" {
  name         = "password"
  key_vault_id = data.azurerm_key_vault.datakeyvault.id
}
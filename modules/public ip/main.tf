resource "azurerm_public_ip" "my_public_ip" {
  name                = var.myPublicIP
  location            = var.location
  resource_group_name = var.rg2
  allocation_method   = var.allocation_method
  
}
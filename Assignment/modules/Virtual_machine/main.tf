resource "azurerm_network_interface" "vm_nic" {
  name                = var.vm-nic
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    public_ip_address_id = data.azurerm_public_ip.publicip.id
    name                          = "internal"
    subnet_id                    = data.azurerm_subnet.fsubnet.id
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_linux_virtual_machine" "my_vm" {
  name                = var.myvmname
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = data.azurerm_key_vault_secret.username.value
  network_interface_ids = [
    azurerm_network_interface.vm_nic.id,
  ]
  admin_password = data.azurerm_key_vault_secret.password.value

  os_disk {
   
    caching           = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.publisher_name
    offer     = var.product_id
    sku       = var.plan_id
    version   = "latest"
  }
    disable_password_authentication = false
}
module "resource_group" {
  source   = "../modules/Resource_group"
  rg       = "resource_group1"
  location = "Central india"

}
module "virtual_network" {
  depends_on          = [module.resource_group]
  source              = "../modules/virtual_network"
  name                = "vnet"
  location            = "Central india"
  resource_group_name = "rajesh1912"
  address_space       = ["10.0.0.0/16"]

}
module "frontend_subnet" {
  depends_on           = [module.virtual_network]
  source               = "../modules/Subnet"
  name                 = "fsubnet"
  resource_group_name  = "rajesh1912"
  virtual_network_name = "vnet"
  address_prefixes     = ["10.0.1.0/24"]

}
module "backend_subnet" {
  depends_on           = [module.virtual_network]
  source               = "../modules/Subnet"
  name                 = "bsubnet"
  resource_group_name  = "rajesh1912"
  virtual_network_name = "vnet"
  address_prefixes     = ["10.0.2.0/24"]

}
module "public_ip_frontend" {
  source            = "../modules/public ip"
  myPublicIP        = "rajeshpip_frontend"
  location          = "Central india"
  rg2               = "rajesh1912"
  allocation_method = "Static"

}
module "public_ip_backend" {
  source            = "../modules/public ip"
  myPublicIP        = "rajeshpip_backend"
  location          = "Central india"
  rg2               = "rajesh1912"
  allocation_method = "Static"
}

# module "frontend_vm" {
#   depends_on = [ module.frontend_subnet ]
#   source = "../modules/Virtual_machine"
#   location = "Central india"
#   resource_group_name = "rajesh1912"
#   myvmname = "rajfrontendvm"
#  vm-nic = "nic_frontend"
#   vm_size = "Standard_D2s_v3"
#   publisher_name = "Canonical"
#   product_id     = "UbuntuServer"
#   plan_id       = "16_04-lts-gen2"
#   #version   = "latest"
#   fsubnet = "fsubnet"
#   frontendip = "rajeshpip_frontend"
#   vnetname = "vnet"

# }

# module "backend_vm" {
#   source = "../modules/Virtual_machine"
#   location = "Central india"
#   resource_group_name = "rajesh1912"
#   myvmname = "rajvmbackend"
#   vm-nic = "nic_backend"
#   vm_size = "Standard_B1s"
#   publisher_name  = "Canonical"
#   product_id  = "UbuntuServer"
#   plan_id = "16_04-lts-gen2"
#   #version   = "latest"
#  fsubnet = "bsubnet"
#  vnetname = "vnet"
#  frontendip = "rajeshpip_backend"
# }



module "sql_server" {
  source          = "../modules/azurerm_sql_server"
  sql_server_name = "rajeshsqlserver"
  resource_group  = "rajesh1912"
  location        = "Central india"
  username        = "rajesh@123"
  password        = "raj@pass9204"

}

module "database" {


  source = "../modules/azurerm_sql_database1"
  databasename = "rajdatabase"
  servername = "rajeshsqlserver"
  resource_group = "rajesh1912"
  
}














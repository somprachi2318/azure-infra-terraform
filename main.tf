module "resource_group" {

  source = "./modules/resource_group"

  rg_name  = var.rg_name
  location = var.location
  tags     = var.tags

}

module "vnet" {
  source = "./modules/vnet"

  vnet_name           = var.vnet_name
  location            = var.location
  resource_group_name = module.resource_group.resource_group_name
  address_space       = var.vnet_address_space
  tags                = var.tags
}

module "subnet" {
  source = "./modules/subnet"

  subnet_name          = var.subnet_name
  resource_group_name  = module.resource_group.resource_group_name
  virtual_network_name = module.vnet.vnet_name
  address_prefixes     = var.subnet_address_prefix
}

module "public_ip" {
  source = "./modules/public_ip"

  name                = "${var.vm_name}-pip"
  location            = var.location
  resource_group_name = module.resource_group.resource_group_name
  tags                = var.tags
}

module "nsg" {
  source = "./modules/nsg"

  name                = "${var.vm_name}-nsg"
  location            = var.location
  resource_group_name = module.resource_group.resource_group_name
  allowed_rdp_cidrs   = var.allowed_rdp_cidrs
  tags                = var.tags
}

module "nic" {
  source = "./modules/nic"

  name                      = "${var.vm_name}-nic"
  location                  = var.location
  resource_group_name       = module.resource_group.resource_group_name
  subnet_id                 = module.subnet.subnet_id
  public_ip_address_id      = module.public_ip.public_ip_id
  network_security_group_id = module.nsg.nsg_id
  tags                      = var.tags
}

module "vm" {
  source = "./modules/vm"

  vm_name              = var.vm_name
  location             = var.location
  resource_group_name  = module.resource_group.resource_group_name
  network_interface_id = module.nic.nic_id
  vm_size              = var.vm_size
  zone                 = var.vm_zone
  admin_username       = var.admin_username
  admin_password       = var.admin_password
  tags                 = var.tags
}
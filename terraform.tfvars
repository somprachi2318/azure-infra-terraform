rg_name  = "rg-windows-vm-dev"
location = "Central India"

vnet_name          = "vnet-production"
vnet_address_space = ["10.0.0.0/16"]

subnet_name           = "snet-web"
subnet_address_prefix = ["10.0.1.0/24"]

vm_name           = "vm-windows-dev"
vm_size           = "Standard_D2lds_v6"
vm_zone           = "3"
admin_username    = "azureadmin"
allowed_rdp_cidrs = ["202.173.125.191/32"]

tags = {
  environment = "dev"
  project     = "windows-vm"
  managed_by  = "terraform"
}
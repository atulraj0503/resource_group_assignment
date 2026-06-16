module "rg" {
  source   = "./modules/resource_group"
  rg_name  = var.rg_name
  location = var.location
}

module "vnet" {
  source              = "./modules/vnet"
  vnets               = var.vnets
  resource_group_name = module.rg.rg_name
  location            = var.location
}

module "subnet" {
  source              = "./modules/subnet"
  subnets             = var.subnets
  resource_group_name = module.rg.rg_name

  depends_on = [
    module.vnet
  ]
}
module "vm" {

  source = "./modules/vm"

  resource_group_name = module.rg.rg_name
  location            = var.location

  subnet_id = module.subnet.subnet_ids["frontend-subnet"]

  depends_on = [
    module.subnet
  ]
}
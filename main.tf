resource "azurerm_resource_group" "main" {
  name     = "${local.name_prefix}-rg"
  location = var.location

  tags = local.common_tags
}


module "network" {
  source = "./modules/network"

  vnet_name          = "${local.name_prefix}-vnet"
  vnet_address_space = ["10.0.0.0/16"]

  web_subnet_name   = "${local.name_prefix}-web-subnet"
  web_subnet_prefix = "10.0.1.0/24"

  app_subnet_name   = "${local.name_prefix}-app-subnet"
  app_subnet_prefix = "10.0.2.0/24"

  db_subnet_name   = "${local.name_prefix}-db-subnet"
  db_subnet_prefix = "10.0.3.0/24"

  admin_source_cidr = var.admin_source_cidr

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  tags = local.common_tags
}

module "web_vm" {
  source = "./modules/vm"

  vm_name = "${local.name_prefix}-web-vm"

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  subnet_id = module.network.web_subnet_id

  vm_size = local.vm_size[local.environment]

  admin_username      = var.admin_username
  ssh_public_key      = var.ssh_public_key

  enable_public_ip = true

  tags = local.common_tags
}

module "app_vm" {
  source = "./modules/vm"

  vm_name = "${local.name_prefix}-app-vm"

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  subnet_id = module.network.app_subnet_id

  vm_size = local.vm_size[local.environment]

  admin_username      = var.admin_username
  ssh_public_key = var.ssh_public_key

  enable_public_ip = false

  tags = local.common_tags
}

module "db_vm" {
  source = "./modules/vm"

  vm_name = "${local.name_prefix}-db-vm"

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  subnet_id = module.network.db_subnet_id

  vm_size = local.vm_size[local.environment]

  admin_username      = var.admin_username
  ssh_public_key      = var.ssh_public_key

  enable_public_ip = false

  tags = local.common_tags
}


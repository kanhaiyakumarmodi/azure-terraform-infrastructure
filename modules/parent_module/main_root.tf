module "resource_group_root" {
  source = "../Child_module/Rgs"
  rgs    = var.rgs_root
}

module "vnet_root" {
  depends_on = [module.resource_group_root]

  source = "../Child_module/vnet"
  vnet   = var.vnet_root
}

module "subnet_root" {
  depends_on = [module.vnet_root]

  source = "../Child_module/subnet"
  subnet = var.subnet_root
}

module "pip_root" {
  depends_on = [module.resource_group_root]

  source = "../Child_module/pip"
  pip    = var.pip_root
}

module "root_vm" {
  depends_on = [module.subnet_root]

  source = "../Child_module/vms"
  vms    = var.vms_root
}

module "bastion_root" {
  depends_on = [module.subnet_root, module.pip_root]

  source  = "../Child_module/bastion"
  bastion = var.bastion_root
}
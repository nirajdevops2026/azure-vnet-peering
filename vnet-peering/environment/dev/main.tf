module "rg" {
  source = "../modules/resource_group"
  rg = var.rg
}

module "vnet" {
  source = "../modules/virtual_network"
  vnet = var.vnet
  depends_on = [ module.rg ]
}
module "subnet" {
  source = "../modules/subnet"
  subnet = var.subnet
  depends_on = [ module.rg, module.vnet ]
}

# module "pip" {
#   source = "../modules/public_ip"
#   pip = var.pip
#   depends_on = [ module.rg ]
# }

module "nic" {
  source = "../modules/nic"
  nic = var.nic
  depends_on = [ module.subnet, module.pip ]
}
 module "nsg" {
   source = "../modules/nsg"
   nsg = var.nsg
   depends_on = [ module.rg, module.nic,  ]
 }

module "peering" {
  source = "../modules/vnet_peering"
  peering = var.peering
  depends_on = [ module.rg, module.vnet,]
}
module "peering-02" {
  source = "../modules/vnet2_peering"
  peering-02 = var.peering-02
  depends_on = [ module.rg, module.vnet ]
}


# module "vm1" {
#   source = "../modules/linux_vm"
#   vm = var.vm
#   depends_on = [ module.rg, module.nic ]
# }
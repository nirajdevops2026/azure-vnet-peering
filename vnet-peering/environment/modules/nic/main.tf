variable "nic" {
  type = any
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.nic
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = each.value.ip_configuration.private_ip_address_allocation
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}


data "azurerm_subnet" "subnet" {
  for_each = var.nic
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "pip" {
  for_each = var.nic
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}

output "nic" {
  value = azurerm_network_interface.nic
}
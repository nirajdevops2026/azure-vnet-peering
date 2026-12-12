variable "peering-02" {
  type = any
}
resource "azurerm_virtual_network_peering" "peering" {
  for_each                     = var.peering-02
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  virtual_network_name         = each.value.virtual_network_name
  remote_virtual_network_id    = data.azurerm_virtual_network.vnet[each.key].id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}
data "azurerm_virtual_network" "vnet" {
  for_each = var.peering-02
  name                = each.value. remote_virtual_network_id
  resource_group_name = each.value.resource_group_name 
}
variable "rg" {
  type = any
}

resource "azurerm_resource_group" "rg" {
  for_each = var.rg
  name     = each.value.name
  location = each.value.location
}

output "rg" {
  value = azurerm_resource_group.rg
}
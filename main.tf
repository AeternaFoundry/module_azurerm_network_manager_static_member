resource "azurerm_network_manager_static_member" "network_manager_static_members" {
  for_each = var.network_manager_static_members

  name                      = each.value.name
  network_group_id          = each.value.network_group_id
  target_virtual_network_id = each.value.target_virtual_network_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}


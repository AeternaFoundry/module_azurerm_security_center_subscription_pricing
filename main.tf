resource "azurerm_security_center_subscription_pricing" "security_center_subscription_pricings" {
  for_each = var.security_center_subscription_pricings

  tier          = each.value.tier
  resource_type = each.value.resource_type
  subplan       = each.value.subplan

  dynamic "extension" {
    for_each = each.value.extension != null ? each.value.extension : []
    content {
      additional_extension_properties = extension.value.additional_extension_properties
      name                            = extension.value.name
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}


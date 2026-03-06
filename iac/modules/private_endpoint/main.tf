
resource "azurerm_private_endpoint" "pe" {
  name                = var.pe_name
  location            = var.location
  resource_group_name = var.rg_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "blob-connection"
    private_connection_resource_id = var.storage_id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }

}
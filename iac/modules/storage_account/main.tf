resource "azurerm_storage_account" "storage" {
  name                     = var.storage_name
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
  min_tls_version          = "TLS1_2"

}

resource "azurerm_storage_container" "blob" {
  name                  = "blobcontainer"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}

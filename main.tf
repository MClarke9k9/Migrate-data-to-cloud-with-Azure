data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

resource "random_string" "storage_suffix" {
  length  = 6
  special = false
  upper   = false
}

resource "azurerm_storage_account" "storage" {
  name                     = "storage${var.name_suffix}${random_string.storage_suffix.result}"
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location

  account_tier             = "Standard"
  account_replication_type = "GRS"
  account_kind             = "StorageV2"

  is_hns_enabled = true

  min_tls_version = "TLS1_2"
}

resource "azurerm_storage_container" "demo" {
  name                  = "democontainer"
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}
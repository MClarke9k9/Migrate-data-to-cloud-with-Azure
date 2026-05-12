output "storage_account_name" {
  value = azurerm_storage_account.storage.name
}

output "container_name" {
  value = azurerm_storage_container.demo.name
}

output "blob_url" {
  value = "https://${azurerm_storage_account.storage.name}.blob.core.windows.net/${azurerm_storage_container.demo.name}"
}

output "azcopy_upload_command" {
  value = "azcopy copy \"<local-folder-path>\" \"https://${azurerm_storage_account.storage.name}.blob.core.windows.net/${azurerm_storage_container.demo.name}\" --recursive=true"
}

output "azcopy_sync_command" {
  value = "azcopy sync \"<local-folder-path>\" \"https://${azurerm_storage_account.storage.name}.blob.core.windows.net/${azurerm_storage_container.demo.name}\" --recursive=true"
}
output "function_app_name" {
  description = "The name of the Function App"
  value       = length(azurerm_linux_function_app.this) > 0 ? azurerm_linux_function_app.this[0].name : length(azurerm_windows_function_app.this) > 0 ? azurerm_windows_function_app.this[0].name : null
}

output "function_app_default_hostname" {
  description = "Default hostname of the Function App"
  value       = length(azurerm_linux_function_app.this) > 0 ? azurerm_linux_function_app.this[0].default_hostname : length(azurerm_windows_function_app.this) > 0 ? azurerm_windows_function_app.this[0].default_hostname : null
}

output "storage_account_name" {
  description = "The storage account used by the Function App"
  value       = azurerm_storage_account.this.name
}

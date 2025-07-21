

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.this.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}


resource "azurerm_service_plan" "this" {
  name                = var.service_plan_name
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  os_type             = var.os_type
  sku_name            = var.sku_name
}

# Linux Function App
resource "azurerm_linux_function_app" "this" {
  count                      = var.os_type == "linux" ? 1 : 0
  name                       = var.function_app_name
  location                   = var.location
  resource_group_name        = azurerm_resource_group.this.name
  service_plan_id            = azurerm_service_plan.this.id
  storage_account_name       = azurerm_storage_account.this.name
  storage_account_access_key = azurerm_storage_account.this.primary_access_key

  site_config {
    application_stack {
      python_version         = var.runtime == "python"  ? var.runtime_version : null
      node_version           = var.runtime == "node"    ? var.runtime_version : null
      dotnet_version         = var.runtime == "dotnet"  ? var.runtime_version : null
      powershell_core_version = var.runtime == "powershell" ? var.runtime_version : null
    }
  }

  app_settings = merge({
    FUNCTIONS_WORKER_RUNTIME = var.runtime
    WEBSITE_RUN_FROM_PACKAGE = "1"
  }, var.app_settings)
}

# Windows Function App
resource "azurerm_windows_function_app" "this" {
  count                      = var.os_type == "windows" ? 1 : 0
  name                       = var.function_app_name
  location                   = var.location
  resource_group_name        = azurerm_resource_group.this.name
  service_plan_id            = azurerm_service_plan.this.id
  storage_account_name       = azurerm_storage_account.this.name
  storage_account_access_key = azurerm_storage_account.this.primary_access_key

  site_config {
    application_stack {
      dotnet_version         = var.runtime == "dotnet"  ? var.runtime_version : null
      node_version           = var.runtime == "node"    ? var.runtime_version : null
      powershell_core_version = var.runtime == "powershell" ? var.runtime_version : null
    }
  }

  app_settings = merge({
    FUNCTIONS_WORKER_RUNTIME = var.runtime
    WEBSITE_RUN_FROM_PACKAGE = "1"
  }, var.app_settings)
}

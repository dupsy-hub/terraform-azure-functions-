

# Shared App Service Plan
resource "azurerm_service_plan" "this" {
  name                = "${var.service_plan_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = var.os_type
  sku_name            = var.sku_name
  tags                = var.tags
}

# Storage Account
resource "azurerm_storage_account" "this" {
  name                     = "${var.storage_account_name}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
  tags                     = var.tags
}

# Linux Function App
resource "azurerm_linux_function_app" "this" {
  count                      = var.os_type == "Linux" ? 1 : 0
  name                       = "${var.function_app_name}-${var.environment}"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  service_plan_id            = azurerm_service_plan.this.id
  storage_account_name       = azurerm_storage_account.this.name
  storage_account_access_key = azurerm_storage_account.this.primary_access_key

  site_config {
    application_stack {
      node_version = var.runtime == "node" ? var.runtime_version : null
      python_version          = var.runtime == "python" ? var.runtime_version : null
      dotnet_version          = var.runtime == "dotnet" ? var.runtime_version : null
      powershell_core_version = var.runtime == "powershell" ? var.runtime_version : null
    }
  }

  app_settings = merge({
    FUNCTIONS_WORKER_RUNTIME = var.runtime
    WEBSITE_RUN_FROM_PACKAGE = "1"
  }, var.app_settings)

  dynamic "connection_string" {
    for_each = { for i, cs in var.connection_strings : "${cs.name}-${i}" => cs }

    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# Windows Function App
resource "azurerm_windows_function_app" "this" {
  count                      = var.os_type == "Windows" ? 1 : 0
  name                       = "${var.function_app_name}-${var.environment}"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  service_plan_id            = azurerm_service_plan.this.id
  storage_account_name       = azurerm_storage_account.this.name
  storage_account_access_key = azurerm_storage_account.this.primary_access_key

  site_config {
    application_stack {
      node_version = var.runtime == "node" ? var.runtime_version : null
      dotnet_version          = var.runtime == "dotnet" ? var.runtime_version : null
      powershell_core_version = var.runtime == "powershell" ? var.runtime_version : null
    }
  }

  app_settings = merge({
    FUNCTIONS_WORKER_RUNTIME = var.runtime
    WEBSITE_RUN_FROM_PACKAGE = "1"
  }, var.app_settings)

  dynamic "connection_string" {
    for_each = { for i, cs in var.connection_strings : "${cs.name}-${i}" => cs }

    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}


# Conditional Role Assignment for identity-based access
resource "azurerm_role_assignment" "function_storage_contributor" {
  count                = var.storage_account_access_identity_based ? 1 : 0
  principal_id         = coalesce(
    azurerm_linux_function_app.this[0].identity[0].principal_id,
    azurerm_windows_function_app.this[0].identity[0].principal_id
  )
  role_definition_name = "Storage Blob Data Contributor"
  scope                = data.azurerm_storage_account.this.id
}

resource "azurerm_service_plan" "this" {
  name                = "${var.service_plan_name}-${var.environment}"
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = var.os_type
  sku_name            = var.sku_name
  tags                = var.tags
}

# Linux Function App
resource "azurerm_linux_function_app" "this" {
  count                      = var.os_type == "Linux" ? 1 : 0
  name                       = "${var.function_app_name}-${var.environment}"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  service_plan_id            = azurerm_service_plan.this.id
  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_identity_based ? null : data.azurerm_storage_account.this.primary_access_key

  site_config {
    application_stack {
      node_version            = var.runtime == "node" ? var.runtime_version : null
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

  depends_on = var.storage_account_access_identity_based ? [
    azurerm_role_assignment.function_storage_contributor
  ] : []
}

# Windows Function App
resource "azurerm_windows_function_app" "this" {
  count                      = var.os_type == "Windows" ? 1 : 0
  name                       = "${var.function_app_name}-${var.environment}"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  service_plan_id            = azurerm_service_plan.this.id
  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_identity_based ? null : data.azurerm_storage_account.this.primary_access_key

  site_config {
    application_stack {
      node_version            = var.runtime == "node" ? var.runtime_version : null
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

  depends_on = var.storage_account_access_identity_based ? [
    azurerm_role_assignment.function_storage_contributor
  ] : []
}
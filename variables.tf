
variable "resource_group_name" {
  description = "Name of the resource group where the Function App will be deployed"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
}

variable "environment" {
  description = "Workspace environemnt, e.g dev or prod"
  type = string
}

variable "function_app_name" {
  description = "Name of the Azure Function App"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the Storage Account (must be globally unique and without hyphens)"
  type        = string
}

variable "storage_account_primary_access_key" {
  description = "stroage account access key"
  type = string
}

variable "service_plan_name" {
  description = "Name of the App Service Plan"
  type        = string
}

variable "sku_name" {
  description = "SKU for the App Service Plan (Y1 = Consumption Plan)"
  type        = string
  default     = "Y1"
}

variable "os_type" {
  description = "OS type (Linux or Windows)"
  type        = string
  default     = "Linux"
}

variable "account_tier" {
  description = "Account tier"
  type = string
  default = "Standard"
}

variable "account_replication_type" {
  type = string
  default = "LRS"
}

variable "runtime" {
  description = "Runtime for the Function App (e.g., node, python)"
  type        = string
  default     = "node"
}

variable "runtime_version" {
  description = "Version of the selected runtime (e.g., 18 for Node.js)"
  type        = string
  default     = "18"
}

variable "app_settings" {
  description = "App settings to be set in the Function App"
  type        = map(string)
  default     = {}
}

variable "connection_strings" {
  description = "List of connection strings"
  type = list(object({
    name  = string
    type  = string
    value = string
  }))
  default = []
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
}

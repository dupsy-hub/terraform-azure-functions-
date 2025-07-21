
variable "resource_group_name" {
  description = "Name of the resource group where function app will be deployed"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
}

variable "function_app_name" {
  description = "Name of the Azure Function App"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the Storage Account (must be globally unique)"
  type        = string
}

variable "service_plan_name" {
  description = "Name of the App Service Plan for the Function App"
  type        = string
}

variable "sku_name" {
  description = "SKU for the App Service Plan"
  type        = string
  default     = "Y1" 
}


variable "os_type" {
  type        = string
  description = "OS type for the function app ('linux' or 'windows')"
  default     = "linux"
}

variable "runtime" {
  description = "Function App runtime stack (e.g. dotnet, node, python, java)"
  type        = string
  default     = "node"
}

variable "runtime_version" {
  description = "Runtime version (e.g. 16 for Node, 4 for dotnet, 3.8 for Python)"
  type        = string
  default     = "16"
}

variable "app_settings" {
  description = "Additional application settings for the Function App"
  type        = map(string)
  default     = {}
}

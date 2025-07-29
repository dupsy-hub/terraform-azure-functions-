# terraform-azure-functions

``` hcl
module "function_app" {
   source = "../terraform-azure-functions"  # Update to actual module path or registry URL
   resource_group_name      = "dev-rg"
   location                 = "westeurope"
   environment              = "dev"
   function_app_name        = "myapp-func"
   storage_account_name     = "funcstoracc001"
   service_plan_name        = "service-plan"
   account_tier             = "Standard"
   account_replication_type = "LRS"
   sku_name                 = "S1"
   os_type                  = "Linux"
   runtime                  = "node"
   runtime_version          = "18"
   app_settings = {}
   tags = {}
}



```
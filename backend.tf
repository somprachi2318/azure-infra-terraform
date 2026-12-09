terraform {
  backend "azurerm" {
    resource_group_name  = "Terra-Backend"
    storage_account_name = "somsonu2318"
    container_name       = "azure-backend"
    key                  = "terraform.tfstate"
    use_azuread_auth     = true
    use_oidc             = true
  }
}

terraform {
  required_providers {   
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=4.7.0"
    }
  }

  backend "azurerm" {
    subscription_id      = "b6716e3d-7303-4e2d-b10f-3d54b877a241"
    resource_group_name  = "rg-ado-test-001"
    storage_account_name = "satfstatersk"
    container_name       = "terraformstate"
    key                  = "testiac.tfstate"
    use_azuread_auth     = true
  }
}

# ✅ DEFAULT provider (MANDATORY)
provider "azurerm" {
  features {}
}
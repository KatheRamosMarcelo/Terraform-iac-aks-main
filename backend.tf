terraform {
  backend "azurerm" {
    resource_group_name  = "aksResourceGroup"
    storage_account_name = "staks5531kath"
    container_name       = "containerkrmaks5531"
    key                  = "terraform.tfstate"
  }
}

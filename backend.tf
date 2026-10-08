# terraform {
#   backend "azurerm" {
#     resource_group_name  = "tf-state-rg"
#     storage_account_name = "tfremotestateacc"
#     container_name       = "3tiercontainer"
#     key                  = "three-tier.tfstate"
#   }
# }
terraform {
  cloud {
    organization = "rohitxr-org"

    workspaces {
      project = "3-tier"
      tags = ["3-tier"]
    }
  }
}
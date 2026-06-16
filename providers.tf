terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.77"
    }
  }

  # Remote state in Azure Blob Storage. Concrete values are injected at
  # `terraform init` time by the pipeline (TerraformTaskV4 backend* inputs) or
  # locally via `terraform init -backend-config=...`. Kept empty so the same
  # code works across environments with a per-environment state key.
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

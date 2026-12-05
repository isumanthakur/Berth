terraform {
  required_version = ">= 1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Local state for now. Moves to an Azure Storage backend once
  # the project is deployed for real (see README roadmap).
}

provider "azurerm" {
  features {}
  # Subscription comes from the ARM_SUBSCRIPTION_ID env var,
  # so no IDs are committed to the repo.
}

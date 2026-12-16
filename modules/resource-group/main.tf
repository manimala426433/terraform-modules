terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
  }
}

locals {
  name = "${var.project_name}-${var.environment}-rg"

  tags = merge(var.tags, {
    project     = var.project_name
    environment = var.environment
  })
}

resource "azurerm_resource_group" "this" {
  name     = local.name
  location = var.location
  tags     = local.tags
}

terraform {
  required_version = ">= 0.12"
}

linter "tflint" {
  enabled = true
}

plugin "aws" {
  enabled = false
}

plugin "azurerm" {
  enabled = true
}

plugin "kubernetes" {
  enabled = true
}

rules {
  aws {
    enabled = false
  }

  azurerm {
    enabled = true
    # Add specific Azure rules here
  }

  kubernetes {
    enabled = true
    # Add specific Kubernetes rules here
  }
}
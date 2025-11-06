provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "aks_rg" {
  name     = var.resource_group_name
  location = var.location
}

module "networking" {
  source              = "./modules/networking"
  resource_group_name = azurerm_resource_group.aks_rg.name
  location           = azurerm_resource_group.aks_rg.location
}

module "aks" {
  source              = "./modules/aks"
  resource_group_name = azurerm_resource_group.aks_rg.name
  location           = azurerm_resource_group.aks_rg.location
  dns_prefix         = var.dns_prefix
  agent_count        = var.agent_count
  agent_vm_size      = var.agent_vm_size
  network_plugin     = var.network_plugin
}

module "monitoring" {
  source              = "./modules/monitoring"
  resource_group_name = azurerm_resource_group.aks_rg.name
  location           = azurerm_resource_group.aks_rg.location
}

output "aks_cluster_name" {
  value = module.aks.aks_cluster_name
}

output "aks_cluster_endpoint" {
  value = module.aks.aks_cluster_endpoint
}
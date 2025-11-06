provider "azurerm" {
  features {}
}

provider "kubernetes" {
  host                   = azurerm_kubernetes_cluster.aks.kube_admin_config.0.host
  token                  = data.azurerm_kubernetes_cluster_auth.aks.token
  client_certificate     = base64decode(data.azurerm_kubernetes_cluster_auth.aks.client_certificate)
  client_key            = base64decode(data.azurerm_kubernetes_cluster_auth.aks.client_key)
  cluster_ca_certificate = base64decode(data.azurerm_kubernetes_cluster_auth.aks.cluster_ca_certificate)
}
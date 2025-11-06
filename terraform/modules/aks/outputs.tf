output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.example.name
}

output "aks_cluster_endpoint" {
  value = azurerm_kubernetes_cluster.example.kube_admin_config.0.host
}

output "aks_cluster_kube_config" {
  value = azurerm_kubernetes_cluster.example.kube_admin_config.0.raw_config
}
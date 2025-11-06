output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.example.name
}

output "aks_cluster_endpoint" {
  value = azurerm_kubernetes_cluster.example.kube_admin_config.0.host
}

output "aks_cluster_client_certificate" {
  value = azurerm_kubernetes_cluster.example.kube_admin_config.0.client_certificate
}

output "aks_cluster_client_key" {
  value = azurerm_kubernetes_cluster.example.kube_admin_config.0.client_key
}

output "aks_cluster_ca_certificate" {
  value = azurerm_kubernetes_cluster.example.kube_admin_config.0.cluster_ca_certificate
}

output "aks_cluster_resource_group" {
  value = azurerm_resource_group.example.name
}
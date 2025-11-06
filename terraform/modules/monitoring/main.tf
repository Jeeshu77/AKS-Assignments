resource "azurerm_monitor_diagnostic_setting" "aks_diagnostics" {
  name               = "aks-diagnostics"
  target_resource_id = azurerm_kubernetes_cluster.aks.id

  log {
    category = "kube-apiserver"
    enabled  = true
  }

  log {
    category = "kube-controller-manager"
    enabled  = true
  }

  log {
    category = "kube-scheduler"
    enabled  = true
  }

  log {
    category = "containerinsights"
    enabled  = true
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }

  workspace_id = azurerm_log_analytics_workspace.monitoring_workspace.id
}

resource "azurerm_log_analytics_workspace" "monitoring_workspace" {
  name                = "monitoring-workspace"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

output "monitoring_workspace_id" {
  value = azurerm_log_analytics_workspace.monitoring_workspace.id
}
variable "resource_group_name" {
  description = "The name of the resource group where the AKS cluster will be deployed."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be deployed."
  type        = string
  default     = "East US"
}

variable "aks_cluster_name" {
  description = "The name of the AKS cluster."
  type        = string
}

variable "node_count" {
  description = "The number of nodes in the AKS cluster."
  type        = number
  default     = 3
}

variable "node_vm_size" {
  description = "The size of the virtual machines for the AKS nodes."
  type        = string
  default     = "Standard_DS2_v2"
}

variable "enable_monitoring" {
  description = "Enable monitoring for the AKS cluster."
  type        = bool
  default     = true
}

variable "network_plugin" {
  description = "The network plugin to use for the AKS cluster."
  type        = string
  default     = "azure"
}

variable "dns_prefix" {
  description = "The DNS prefix for the AKS cluster."
  type        = string
}

variable "service_principal_id" {
  description = "The client ID of the service principal used for AKS."
  type        = string
}

variable "service_principal_secret" {
  description = "The client secret of the service principal used for AKS."
  type        = string
}
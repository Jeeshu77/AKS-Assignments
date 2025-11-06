#!/bin/bash

# Set variables
RESOURCE_GROUP="your-resource-group"
AKS_CLUSTER_NAME="your-aks-cluster-name"
LOCATION="your-location"

# Login to Azure
az login

# Set the subscription (if necessary)
az account set --subscription "your-subscription-id"

# Get AKS credentials
az aks get-credentials --resource-group $RESOURCE_GROUP --name $AKS_CLUSTER_NAME

# Deploy microservices using kubectl
kubectl apply -k k8s/overlays/prod

# Verify deployments
kubectl get deployments -n your-namespace

# Optional: Install monitoring tools
kubectl apply -k monitoring/prometheus
kubectl apply -k monitoring/grafana

echo "Deployment to AKS completed successfully."
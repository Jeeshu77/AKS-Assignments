# Deployment Runbook for AKS Microservices

## Overview
This runbook provides step-by-step instructions for deploying the microservice-based application on Azure Kubernetes Service (AKS). It includes prerequisites, deployment steps, and post-deployment verification.

## Prerequisites
- Azure account with sufficient permissions to create resources.
- Azure CLI installed and configured.
- Terraform installed.
- kubectl installed and configured to interact with the AKS cluster.
- Access to the source code repository.

## Deployment Steps

### Step 1: Provision AKS Cluster
1. Navigate to the Terraform configuration directory:
   ```bash
   cd terraform
   ```
2. Initialize Terraform:
   ```bash
   terraform init
   ```
3. Review the planned changes:
   ```bash
   terraform plan
   ```
4. Apply the Terraform configuration to provision the AKS cluster:
   ```bash
   terraform apply
   ```

### Step 2: Configure kubectl
1. Get the AKS credentials to configure kubectl:
   ```bash
   az aks get-credentials --resource-group <your-resource-group> --name <your-aks-cluster-name>
   ```

### Step 3: Deploy Microservices
1. Navigate to the Kubernetes base directory:
   ```bash
   cd k8s/base
   ```
2. Deploy microservice-1:
   ```bash
   kubectl apply -f microservice-1/deployment.yaml
   kubectl apply -f microservice-1/service.yaml
   ```
3. Deploy microservice-2:
   ```bash
   kubectl apply -f microservice-2/deployment.yaml
   kubectl apply -f microservice-2/service.yaml
   ```

### Step 4: Monitor Deployments
1. Check the status of the deployments:
   ```bash
   kubectl get deployments
   ```
2. Verify that the services are running:
   ```bash
   kubectl get services
   ```

## Post-Deployment Verification
- Access the application using the external IP of the services.
- Monitor logs for any errors:
  ```bash
  kubectl logs <pod-name>
  ```

## Troubleshooting
- If the deployment fails, check the events for the pods:
  ```bash
  kubectl describe pod <pod-name>
  ```
- Review the Terraform output for any errors during provisioning.

## Conclusion
This runbook outlines the necessary steps to deploy the microservice application on AKS. Ensure to follow each step carefully and verify the deployment to maintain a production-like environment.
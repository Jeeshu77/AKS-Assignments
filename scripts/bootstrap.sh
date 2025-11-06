#!/bin/bash

# This script initializes the environment and installs necessary dependencies for the AKS microservices project.

# Exit immediately if a command exits with a non-zero status
set -e

# Function to install Azure CLI
install_azure_cli() {
    echo "Installing Azure CLI..."
    curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
}

# Function to install Terraform
install_terraform() {
    echo "Installing Terraform..."
    sudo apt-get update && sudo apt-get install -y gnupg software-properties-common
    wget -qO- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
    sudo apt-get update && sudo apt-get install terraform
}

# Function to install kubectl
install_kubectl() {
    echo "Installing kubectl..."
    curl -LO "https://storage.googleapis.com/kubernetes-release/release/$(curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt)/bin/linux/amd64/kubectl"
    chmod +x ./kubectl
    sudo mv ./kubectl /usr/local/bin/kubectl
}

# Function to install Helm
install_helm() {
    echo "Installing Helm..."
    curl https://raw.githubusercontent.com/helm/helm/master/scripts/get-helm-3 | bash
}

# Check if Azure CLI is installed
if ! command -v az &> /dev/null; then
    install_azure_cli
else
    echo "Azure CLI is already installed."
fi

# Check if Terraform is installed
if ! command -v terraform &> /dev/null; then
    install_terraform
else
    echo "Terraform is already installed."
fi

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null; then
    install_kubectl
else
    echo "kubectl is already installed."
fi

# Check if Helm is installed
if ! command -v helm &> /dev/null; then
    install_helm
else
    echo "Helm is already installed."
fi

echo "Environment initialization complete."
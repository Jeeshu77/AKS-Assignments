# AKS Microservices Production Environment

This project provisions a production-like environment on Azure Kubernetes Service (AKS) to host a small microservice-based application. The architecture is designed to ensure scalability, security, and efficient monitoring.

## Project Structure

- **terraform/**: Contains Terraform configurations for provisioning Azure resources.
  - **main.tf**: Main configuration file for Azure resources.
  - **providers.tf**: Specifies the required providers.
  - **variables.tf**: Input variables for customization.
  - **outputs.tf**: Outputs from the Terraform configuration.
  - **versions.tf**: Required Terraform and provider versions.
  - **modules/**: Contains reusable Terraform modules for AKS, networking, and monitoring.

- **k8s/**: Kubernetes manifests for deploying microservices.
  - **base/**: Contains base configurations for microservices.
  - **overlays/**: Customizations for different environments (prod, staging).

- **charts/**: Helm charts for deploying microservices.
  
- **monitoring/**: Configuration for monitoring tools like Prometheus and Grafana.

- **app/**: Source code and Dockerfiles for microservices.

- **ci/**: Continuous Integration and Continuous Deployment configurations.

- **security/**: Security scanning configurations for Terraform.

- **scripts/**: Utility scripts for deployment and environment setup.

- **docs/**: Documentation for architecture, deployment, and monitoring.

## Getting Started

1. **Prerequisites**:
   - Install Terraform.
   - Install Azure CLI.
   - Install kubectl.
   - Install Helm.

2. **Provisioning Resources**:
   - Navigate to the `terraform` directory.
   - Run `terraform init` to initialize the configuration.
   - Run `terraform apply` to provision the resources.

3. **Deploying Microservices**:
   - Use `kubectl` to apply the Kubernetes manifests located in the `k8s` directory.
   - Alternatively, use Helm to deploy the microservices from the `charts` directory.

4. **Monitoring**:
   - Configure Prometheus and Grafana as per the instructions in the `monitoring` directory.

5. **CI/CD**:
   - Set up Azure Pipelines or GitHub Actions as defined in the `ci` directory for automated deployments.

## Security

Ensure to run security scans on Terraform configurations using the scripts provided in the `scripts` directory. Follow the guidelines in the `security` directory for best practices.

## Documentation

Refer to the `docs` directory for detailed documentation on architecture, deployment procedures, and monitoring setups.

## License

This project is licensed under the MIT License.
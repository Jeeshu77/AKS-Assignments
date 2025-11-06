#!/bin/bash

# This script runs security scans on Terraform code using Terrascan and TFLint.

# Set the directory containing Terraform files
TERRAFORM_DIR="../terraform"

# Run Terrascan for security scanning
echo "Running Terrascan..."
terrascan scan -d $TERRAFORM_DIR

# Check if Terrascan succeeded
if [ $? -ne 0 ]; then
    echo "Terrascan found issues in the Terraform code."
    exit 1
fi

# Run TFLint for linting Terraform code
echo "Running TFLint..."
tflint $TERRAFORM_DIR

# Check if TFLint succeeded
if [ $? -ne 0 ]; then
    echo "TFLint found issues in the Terraform code."
    exit 1
fi

echo "Terraform code scanned successfully. No issues found."
# Opella DevOps Technical Challenge

## Overview
This repository provisions Azure infrastructure using Terraform with reusable modules and GitHub Actions CI/CD.

## Features
- Reusable VNET module
- Dev and Prod environments
- Azure Linux VM
- Azure Storage Account
- GitHub Actions pipeline
- Terraform validation and formatting
- Security and tagging best practices

## Folder Structure

```text
modules/
environments/
.github/workflows/
```

## Prerequisites
- Terraform >= 1.5
- Azure CLI
- Azure Subscription
- GitHub Repository

## Deployment

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

## Recommended Improvements
- Remote backend
- tfsec
- tflint
- Azure Key Vault
- NSGs
- Managed Identity

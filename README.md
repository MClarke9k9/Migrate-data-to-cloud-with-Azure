# Azure Blob Storage Migration with Terraform
<img width="1505" height="642" alt="azcopy1" src="https://github.com/user-attachments/assets/ebaa34e6-2363-4319-9cda-47ac3d56b59f" />

## Overview

This project demonstrates how to deploy and manage Azure Blob Storage infrastructure using Terraform and Azure CLI.

The project includes:

- Azure Storage Account deployment
- Blob Container creation
- Hierarchical Namespace (Data Lake Gen2) configuration
- Uploading files to Blob Storage using Azure CLI
- Syncing local files to Azure Blob Storage
- Automating uploads with scheduled tasks

This project is useful for learning:

- Infrastructure as Code (IaC)
- Azure Storage
- Azure Blob Storage
- Azure CLI automation
- Cloud file migration
- Scheduled cloud synchronization

---

# Architecture

```text
Local Files
     │
     ▼
Azure CLI Upload
     │
     ▼
Azure Blob Storage Container
     │
     ▼
Azure Storage Account
```

---

# Technologies Used

- Terraform
- Azure Storage Account
- Azure Blob Storage
- Azure CLI
- Windows Scheduled Tasks

---

# Project Structure

```text
Migrate-data-to-cloud-with-Azure/
│
├── providers.tf
├── variables.tf
├── main.tf
├── outputs.tf
├── script.bat
└── README.md
```

---

# Prerequisites

Before starting, install the following tools.

---

# Install Terraform

## macOS

```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

Verify installation:

```bash
terraform version
```

---

# Install Azure CLI

## macOS

```bash
brew install azure-cli
```

Verify installation:

```bash
az version
```

---

# Login to Azure

```bash
az login
```

---

# Azure Requirements

You must have:

- Azure Subscription
- Existing Resource Group
- Contributor or Owner access

---

# Terraform Deployment

## Step 1: Initialize Terraform

```bash
terraform init
```

---

## Step 2: Format Terraform Files

```bash
terraform fmt
```

---

## Step 3: Validate Terraform

```bash
terraform validate
```

---

## Step 4: Create Terraform Plan

```bash
terraform plan \
-var="resource_group_name=rg_eastus_XXXXX"
```

---

## Step 5: Deploy Infrastructure

```bash
terraform apply \
-var="resource_group_name=rg_eastus_XXXXX"
```

Type:

```text
yes
```

when prompted.

---

# Resources Created

## Azure Storage Account

Configured with:

- Standard Performance
- Geo-Redundant Storage (GRS)
- Hierarchical Namespace Enabled
- StorageV2 Account Kind

---

## Blob Container

Creates:

```text
democontainer
```

Used for:

- File uploads
- Blob storage synchronization
- Cloud storage migration

---

# Retrieve Terraform Outputs

View all outputs:

```bash
terraform output
```

---

# Troubleshooting

## Azure Login Errors

Run:

```bash
az login
```

---

## Terraform Provider Errors

If you receive resource provider registration errors:

```hcl
provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}
```

---

# Skills Demonstrated

This project demonstrates:

- Terraform
- Azure Blob Storage
- Azure Storage Accounts
- Azure CLI
- Cloud File Migration
- Infrastructure as Code
- Automation
- Scheduled Tasks
- Data Lake Gen2
- Cloud Storage Management

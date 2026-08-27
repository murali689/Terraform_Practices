# Terraform Azure VM Deployment

##  Project Overview

This project shows how to create an **Azure Resource Group and Virtual Machine using Terraform**.

Instead of creating resources manually in the Azure Portal, Terraform is used to create and manage the infrastructure automatically.

##  Technologies Used

* Terraform
* Microsoft Azure
* Azure CLI
* Ubuntu Linux
* GitHub

## Files in This Project

```text
Terraform_Practices/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── .gitignore
└── README.md
```

### `provider.tf`

Defines Azure as the cloud provider for Terraform.

```text
Terraform → Azure
```

### `variables.tf`

Defines the input values used by Terraform.

Example:

Location
VM name
Username
Password
Resource Group name
```

### terraform.tfvars

Contains the actual values for the variables.

Example:

```text
Location = Australia East
VM Name  = vm-devops
```

> Do not upload this file to GitHub if it contains passwords or secrets.

### `main.tf`

Contains the actual Azure infrastructure.

It creates:

```text
Resource Group
      ↓
Virtual Network
      ↓
Subnet
      ↓
Network Security Group
      ↓
Public IP
      ↓
Network Interface
      ↓
Linux Virtual Machine
```

### `outputs.tf`

Displays important information after deployment.

Example:

```text
VM Name
Public IP
Resource Group Name
```

### `.gitignore`

Prevents sensitive and unnecessary Terraform files from being uploaded to GitHub.

Example:

```text
terraform.tfstate
terraform.tfvars
.terraform/
```

---

#  Deployment Steps

## 1. Login to Azure

```bash
az login
```

Check the subscription:

```bash
az account show
```

---

## 2. Initialize Terraform

```bash
terraform init
```

This downloads the required Azure Terraform provider.

---

## 3. Format the Code

```bash
terraform fmt
```

---

## 4. Validate the Configuration

```bash
terraform validate
```

Expected result:

```text
Success! The configuration is valid.
```

---

## 5. Check the Deployment Plan

```bash
terraform plan
```

This shows what Terraform will create in Azure.

---

## 6. Create the Infrastructure

```bash
terraform apply
```

Enter:

```text
yes
```

Terraform will create the Azure resources.

---

# VM Configuration

The VM used in this project:

```text
VM Name:       vm-devops
OS:            Ubuntu 22.04 LTS
Region:        Australia East
VM Size:       Standard_D2s_v5
```

---

# Problem Faced During Deployment

Initially, the VM used:

```text
Standard_B1s
```

Azure returned:

```text
SkuNotAvailable
```

The error indicated that `Standard_B1s` did not have available capacity in the selected Azure region.

We also tested:

```text
Standard_B2s
```

but Azure returned the same type of capacity error.

---

# Solution

We checked the available VM SKUs using Azure CLI:

```bash
az vm list-skus \
  --location australiaeast \
  --resource-type virtualMachines \
  --output table
```

An available SKU was identified:

```text
Standard_D2s_v5
```

The Terraform VM configuration was changed to:

```hcl
size = "Standard_D2s_v5"
```

After that:

```bash
terraform plan
terraform apply
```

was used to deploy the VM.

---

# Connect to the VM

Get the public IP:

```bash
az vm show \
  --resource-group rg-devops-learning \
  --name vm-devops \
  --show-details \
  --query publicIps \
  --output tsv
```

Connect using SSH:

```bash
ssh azureuser@<PUBLIC-IP>
```

---

# Terraform Workflow

The basic Terraform workflow is:

```text
Write Terraform Code
        ↓
terraform init
        ↓
terraform fmt
        ↓
terraform validate
        ↓
terraform plan
        ↓
terraform apply
        ↓
Azure Infrastructure Created
```

---

# Real-World Usage

In a real DevOps environment, Terraform is used to create infrastructure automatically.

Example:

```text
Developer
    ↓
GitHub
    ↓
Jenkins / CI-CD
    ↓
Terraform
    ↓
Azure
    ↓
Infrastructure
```

Instead of manually creating VMs, networks, and other resources through the Azure Portal, DevOps engineers maintain the infrastructure as code.

This makes the infrastructure:

* Repeatable
* Automated
* Version controlled
* Easy to maintain
* Easy to reproduce

---

# Delete Resources

When the project is finished, remove the infrastructure:

```bash
terraform destroy
```

Enter:

```text
yes
```

This helps avoid unnecessary Azure charges.

---

##  Author

**Murali**

Cloud & DevOps Engineer

**Skills:** Azure | Terraform | Docker | Kubernetes | Jenkins | Linux | Git | GitHub
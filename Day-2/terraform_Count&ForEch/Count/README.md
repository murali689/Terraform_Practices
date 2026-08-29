# Terraform - Create Multiple Azure VMs Using Count

## Task

Create multiple Azure Virtual Machines using Terraform `count`.

## Description

In this task, I used Terraform `count` to create multiple Azure Virtual Machines. The number of VMs is controlled by the `count` value.

## Tools Used

* Azure
* Terraform
* Ubuntu
* Azure Virtual Machine

## Steps

### 1. Created Terraform Files

I created the required Terraform files:

```text
main.tf
variables.tf
outputs.tf
provider.tf
```

### 2. Created Azure Resources

Using Terraform, I created:

* Resource Group
* Virtual Network
* Subnet
* Network Security Group
* Public IP
* Network Interface
* Linux Virtual Machines

### 3. Used Count

I used `count` to create multiple VMs.

```hcl
count = 2
```

This creates three VM instances.

I used `count.index` to give each VM a different name:

```hcl
name = "vm-${count.index}"
```

The VMs are created as:

```text
vm-0
vm-1
vm-2
```

### 4. Initialized Terraform

```bash
terraform init
```

### 5. Validated the Configuration

```bash
terraform validate
```

### 6. Checked the Execution Plan

```bash
terraform plan
```

### 7. Created the VMs

```bash
terraform apply
```

After confirmation, Terraform created the multiple VMs in Azure.

### 8. Verified the VMs

I checked the Azure Portal and verified that all the VMs were created successfully.

## Result

Successfully created multiple Azure Virtual Machines using Terraform `count`.

```text
Terraform
    ↓
count = 2
    ↓
VM-0
VM-1
```

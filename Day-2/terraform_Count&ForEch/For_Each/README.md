# Terraform - Create Multiple Azure VMs Using For Each

## Task

Create multiple Azure Virtual Machines using Terraform `for_each`.

## Description

In this task, I used Terraform `for_each` to create multiple Azure Virtual Machines based on different names or configurations.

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

### 3. Used For Each

I used `for_each` with a map to create multiple VMs.

Example:

```hcl
vms = {
  dev  = "Standard_B1s"
  test = "Standard_B1s"
}
```

Then I used:

```hcl
for_each = var.vms
```

I used `each.key` for the VM name:

```hcl
name = "vm-${each.key}"
```

The VMs are created as:

```text
vm-dev
vm-test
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

After confirmation, Terraform created the VMs in Azure.

### 8. Verified the VMs

I checked the Azure Portal and verified that the required VMs were created successfully.

## Result

Successfully created and managed multiple Azure Virtual Machines using Terraform `for_each`.

```text
Terraform
    ↓
for_each
    ↓
dev  → vm-dev
test → vm-test
```

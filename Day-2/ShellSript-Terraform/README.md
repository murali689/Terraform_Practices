Terraform - Azure VM with Nginx
Task

Create an Azure Virtual Machine using Terraform and install Nginx on the VM using a Shell script.

Description

In this task, I created an Azure Virtual Machine using Terraform.
After creating the VM, I used a Shell script to install and start the Nginx web server automatically.

Tools Used
Azure
Terraform
Linux / Ubuntu
Shell Script
Nginx
Steps
1. Created Terraform Files

I created the required Terraform files:

main.tf
nginx.sh

The Terraform configuration was used to create the Azure resources.

2. Created Azure Resources

Using Terraform, I created:

Resource Group
Virtual Network
Subnet
Network Security Group
Public IP
Network Interface
Linux Virtual Machine
3. Created Shell Script

I created a Shell script to install Nginx on the VM.

The script performs the following actions:

apt-get update
apt-get install nginx
systemctl start nginx
systemctl enable nginx
4. Connected the Shell Script with Terraform

I used Terraform to pass the Shell script to the Azure VM during VM creation.

This allows Nginx to be installed automatically without manually logging into the VM.

5. Configured Network Security Group

I allowed HTTP traffic on port 80 through the NSG.

Port 80 → HTTP → Allow

This allows users to access the Nginx web server from the internet.

6. Applied Terraform Configuration

I ran the following commands:

terraform init
terraform validate
terraform plan
terraform apply

Terraform then created the Azure resources and configured the VM.

7. Verified Nginx

After the VM was created, I copied the VM's public IP address and opened it in a browser:

http://<public-ip>

The Nginx welcome page was displayed, confirming that Nginx was installed and running successfully.

Result

The Azure VM was successfully created using Terraform, and Nginx was automatically installed and started using a Shell script.

Terraform
    ↓
Azure VM
    ↓
Shell Script
    ↓
Install Nginx
    ↓
Port 80
    ↓
Nginx Web Page

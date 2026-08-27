variable "location" {
  description = "Azure region"
  type        = string
  default     = "australiaeast"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "rg-nsg-vm"
}

variable "vm_name" {
  description = "Virtual machine name"
  type        = string
  default     = "nsg-test-vm"
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Linux VM administrator username"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key used to access the VM"
  type        = string
}

variable "allowed_ssh_ip" {
  description = "Public IP address allowed to connect through SSH"
  type        = string
}
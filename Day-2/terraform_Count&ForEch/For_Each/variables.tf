variable "vms" {
  type = map(string)

  default = {
    web = "Standard_D2s_v5"
    app = "Standard_D2s_v5"
  }
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "admin_password" {
  type      = string
  sensitive = true
}
variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "rg-devops-task"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "Globally unique App Service name"
  type        = string
}

variable "key_vault_name" {
  description = "Globally unique Key Vault name"
  type        = string
}

variable "sql_server_name" {
  description = "Globally unique SQL server name"
  type        = string
}

variable "sql_database_name" {
  description = "SQL database name"
  type        = string
  default     = "appdb"
}

variable "sql_admin_object_id" {
  description = "Microsoft Entra object ID of the SQL administrator"
  type        = string
}

variable "sql_admin_login" {
  description = "Microsoft Entra administrator login"
  type        = string
}
variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "secureapp"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "sql_database_name" {
  description = "SQL database name"
  type        = string
  default     = "appdb"
}

variable "sql_admin_login" {
  description = "Microsoft Entra administrator login"
  type        = string
}

variable "sql_admin_object_id" {
  description = "Microsoft Entra administrator object ID"
  type        = string
}
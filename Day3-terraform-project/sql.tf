resource "azurerm_mssql_server" "sql" {
  name                = var.sql_server_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  version = "12.0"

  azuread_administrator {
    login_username = var.sql_admin_login
    object_id      = var.sql_admin_object_id
    tenant_id      = data.azurerm_client_config.current.tenant_id
  }

  public_network_access_enabled = true

  minimum_tls_version = "1.2"

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "azurerm_mssql_database" "db" {
  name      = var.sql_database_name
  server_id = azurerm_mssql_server.sql.id

  sku_name = "Basic"

  zone_redundant = false

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
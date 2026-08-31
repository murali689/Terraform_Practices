resource "azurerm_service_plan" "plan" {
  name                = "${var.project_name}-${var.environment}-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  os_type  = "Linux"
  sku_name = "B1"

  tags = {
    Environment = var.environment
  }
}

resource "azurerm_linux_web_app" "app" {
  name                = "${var.project_name}-${var.environment}-webapp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  service_plan_id = azurerm_service_plan.plan.id

  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on = true

    application_stack {
      node_version = "20-lts"
    }
  }

  app_settings = {
    NODE_ENV = "production"

    APPLICATIONINSIGHTS_CONNECTION_STRING = azurerm_application_insights.appinsights.connection_string

    WEBSITE_RUN_FROM_PACKAGE = "1"

    KEY_VAULT_URI = azurerm_key_vault.kv.vault_uri

    SQL_SERVER = azurerm_mssql_server.sql.fully_qualified_domain_name
    SQL_DATABASE = azurerm_mssql_database.db.name
  }

  virtual_network_subnet_id = azurerm_subnet.app.id

  https_only = true

  tags = {
    Environment = var.environment
  }
}
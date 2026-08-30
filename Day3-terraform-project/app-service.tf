resource "azurerm_service_plan" "app" {
  name                = "asp-${var.environment}-devops"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  os_type  = "Linux"
  sku_name = "B1"

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
resource "azurerm_linux_web_app" "app" {
  name                = var.app_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  service_plan_id = azurerm_service_plan.app.id

  https_only = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on = true

    minimum_tls_version = "1.2"

    application_stack {
      dotnet_version = "8.0"
    }
  }

  app_settings = {
    APPLICATIONINSIGHTS_CONNECTION_STRING = azurerm_application_insights.appinsights.connection_string

    ApplicationInsightsAgent_EXTENSION_VERSION = "~3"

    XDT_MicrosoftApplicationInsights_Mode = "recommended"

    AZURE_SQL_SERVER = azurerm_mssql_server.sql.fully_qualified_domain_name

    AZURE_SQL_DATABASE = azurerm_mssql_database.db.name

    AZURE_SQL_CONNECTIONSTRING = "Server=tcp:${azurerm_mssql_server.sql.fully_qualified_domain_name},1433;Database=${azurerm_mssql_database.db.name};Authentication=Active Directory Default;Encrypt=True;TrustServerCertificate=False;"

    KEY_VAULT_URI = azurerm_key_vault.kv.vault_uri
  }

  virtual_network_subnet_id = azurerm_subnet.app.id

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
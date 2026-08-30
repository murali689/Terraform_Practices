resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-${var.environment}-devops"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  sku               = "PerGB2018"
  retention_in_days = 30
}

resource "azurerm_application_insights" "appinsights" {
  name                = "appi-${var.environment}-devops"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  application_type = "web"

  workspace_id = azurerm_log_analytics_workspace.law.id
}
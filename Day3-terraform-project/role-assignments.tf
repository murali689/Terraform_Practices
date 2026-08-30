resource "azurerm_role_assignment" "app_keyvault" {
  scope = azurerm_key_vault.kv.id

  role_definition_name = "Key Vault Secrets User"

  principal_id = azurerm_linux_web_app.app.identity[0].principal_id
}
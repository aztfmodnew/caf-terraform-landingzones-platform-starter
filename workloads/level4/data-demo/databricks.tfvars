databricks_workspaces = {
  dbw_demo = {
    name                                  = "dbw-data-demo"
    resource_group_key                    = "data_demo"
    sku                                   = "premium"
    public_network_access_enabled         = false
    network_security_group_rules_required = "NoAzureDatabricksRules"

    custom_parameters = {
      no_public_ip       = true
      lz_key             = "lz_data_level3"
      vnet_key           = "spoke_data"
      public_subnet_key  = "dbw_public"
      private_subnet_key = "dbw_private"
    }

    diagnostic_profiles = {
      central_logs = {
        definition_key   = "databricks_workspace"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

data_factory = {
  adf_demo = {
    name                   = "adf-data-demo"
    resource_group_key     = "data_demo"
    region                 = "region1"
    public_network_enabled = false

    identity = {
      type = "SystemAssigned"
    }

    private_endpoints = {
      adf_pe = {
        name               = "pe-adf-data-demo"
        resource_group_key = "data_demo"
        region             = "region1"
        lz_key             = "lz_data_level3"
        vnet_key           = "spoke_data"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-adf-data-demo"
          is_manual_connection = false
          subresource_names    = ["dataFactory"]
        }
      }
    }

    diagnostic_profiles = {
      central_logs = {
        definition_key   = "azure_data_factory"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

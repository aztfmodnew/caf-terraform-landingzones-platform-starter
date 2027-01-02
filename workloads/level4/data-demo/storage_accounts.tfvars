storage_accounts = {
  data_lake = {
    name                     = "stdatademodatalake"
    resource_group_key       = "data_demo"
    account_kind             = "StorageV2"
    account_tier             = "Standard"
    account_replication_type = "ZRS"
    is_hns_enabled           = true
    min_tls_version          = "TLS1_2"
    public_network_access    = "Disabled"
    allowed_copy_scope       = "AAD"

    network = {
      default_action = "Deny"
      bypass         = ["AzureServices"]
    }

    private_endpoints = {
      dfs_pe = {
        name               = "pe-stg-data-demo-dfs"
        resource_group_key = "data_demo"
        lz_key             = "lz_data_level3"
        vnet_key           = "spoke_data"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-stg-data-demo-dfs"
          is_manual_connection = false
          subresource_names    = ["dfs"]
        }
      }
      blob_pe = {
        name               = "pe-stg-data-demo-blob"
        resource_group_key = "data_demo"
        lz_key             = "lz_data_level3"
        vnet_key           = "spoke_data"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-stg-data-demo-blob"
          is_manual_connection = false
          subresource_names    = ["blob"]
        }
      }
    }
  }
}

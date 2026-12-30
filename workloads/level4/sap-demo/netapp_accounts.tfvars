netapp_accounts = {
  sap_netapp = {
    name               = "sap-hana"
    resource_group_key = "sap_demo"
    pools = {
      hana_pool = {
        name          = "hana-premium"
        service_level = "Premium"
        size_in_tb    = 4
        volumes = {
          hana_data = {
            name                = "hana-data"
            volume_path         = "hana-data"
            lz_key              = "lz_sap_level3"
            vnet_key            = "spoke_sap"
            subnet_key          = "sap_netapp"
            protocols           = ["NFSv4.1"]
            storage_quota_in_gb = "1024"
          }
        }
      }
    }
  }
}

recovery_vaults = {
  sap_hana_rsv = {
    name                = "sap-hana-rsv"
    resource_group_key  = "sap_demo"
    region              = "region1"
    sku                 = "Standard"
    soft_delete_enabled = true

    backup_policies = {
      vm_workloads = {
        saphana = {
          name                = "sap-hana-daily-policy"
          workload_type       = "SAPHanaDatabase"
          vault_key           = "sap_hana_rsv"
          rg_key              = "sap_demo"
          timezone            = "UTC"
          compression_enabled = false
          protection_policies = {
            saphana_full = {
              policy_type = "Full"
              backup = {
                frequency = "Daily"
                time      = "02:00"
              }
              retention_daily = {
                count = 14
              }
            }
            saphana_log = {
              policy_type = "Log"
              backup = {
                frequency_in_minutes = 15
              }
              simple_retention = {
                count = 7
              }
            }
          }
        }
      }
    }

    diagnostic_profiles = {
      central_logs_region1 = {
        definition_key   = "recovery_vault"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

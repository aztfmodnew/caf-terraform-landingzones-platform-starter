netapp_accounts = {
  sap_netapp = {
    name               = "sap-hana"
    resource_group_key = "sap_demo"

    snapshot_policies = {
      hana_daily_snap = {
        name    = "hana-daily-snap"
        enabled = true
        daily_schedule = {
          snapshots_to_keep = 7
          hour              = 2
          minute            = 0
        }
      }
    }

    backup_vaults = {
      hana_bkv = {
        name = "hana-backup-vault"
      }
    }

    backup_policies = {
      hana_bkp = {
        name                    = "hana-backup-policy"
        daily_backups_to_keep   = 7
        weekly_backups_to_keep  = 4
        monthly_backups_to_keep = 12
        enabled                 = true
      }
    }

    pools = {
      hana_pool = {
        name            = "hana-premium"
        service_level   = "Premium"
        size_in_tb      = 4
        qos_type        = "Auto"
        encryption_type = "Single"
        volumes = {
          hana_data = {
            name                       = "hana-data"
            volume_path                = "hana-data"
            lz_key                     = "lz_sap_level3"
            vnet_key                   = "spoke_sap"
            subnet_key                 = "sap_netapp"
            protocols                  = ["NFSv4.1"]
            storage_quota_in_gb        = 1024
            zone                       = "1"
            network_features           = "Standard"
            security_style             = "unix"
            snapshot_directory_visible = false
            data_protection_advanced_ransomware = {
              protection_enabled = true
            }
          }
        }
      }
    }
  }
}

role_mapping = {
  built_in_role_mapping = {
    storage_accounts = {
      data_lake = {
        "Storage Blob Data Contributor" = {
          managed_identities = {
            lz_key = "lz_data_level3"
            keys   = ["data_engineer_uami"]
          }
        }
      }
    }
    keyvaults = {
      data_kv = {
        "Key Vault Secrets User" = {
          managed_identities = {
            lz_key = "lz_data_level3"
            keys   = ["data_engineer_uami"]
          }
        }
      }
    }
  }
}

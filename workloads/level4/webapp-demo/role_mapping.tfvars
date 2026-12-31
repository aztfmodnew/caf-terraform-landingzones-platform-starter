# Least-privilege RBAC for the Web App's level3 User Assigned Managed Identity (webapp_uami)
role_mapping = {
  built_in_role_mapping = {
    keyvaults = {
      webapp_kv = {
        "Key Vault Secrets User" = {
          managed_identities = {
            lz_key = "lz_webapp_level3"
            keys   = ["webapp_uami"]
          }
        }
      }
    }
    storage_accounts = {
      webapp_stg = {
        "Storage Blob Data Contributor" = {
          managed_identities = {
            lz_key = "lz_webapp_level3"
            keys   = ["webapp_uami"]
          }
        }
      }
    }
  }
}

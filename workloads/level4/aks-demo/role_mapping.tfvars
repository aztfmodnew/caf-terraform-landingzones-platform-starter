role_mapping = {
  built_in_role_mapping = {
    azure_container_registries = {
      aks_acr = {
        "AcrPull" = {
          aks_clusters = {
            keys = ["aks_demo"]
          }
        }
      }
    }
    keyvaults = {
      aks_kv = {
        "Key Vault Secrets User" = {
          managed_identities = {
            lz_key = "lz_aks_level3"
            keys   = ["aks_workload_uami"]
          }
        }
      }
    }
  }
}

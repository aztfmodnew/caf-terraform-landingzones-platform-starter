# Least-privilege RBAC for the AI Landing Zone level3 User Assigned Managed Identity (ai_operator_uami)
role_mapping = {
  built_in_role_mapping = {
    ai_services = {
      ai_demo_account = {
        "Cognitive Services OpenAI User" = {
          managed_identities = {
            lz_key = "lz_ai_level3"
            keys   = ["ai_operator_uami"]
          }
        }
      }
    }
    search_services = {
      ai_search = {
        "Search Index Data Reader" = {
          managed_identities = {
            lz_key = "lz_ai_level3"
            keys   = ["ai_operator_uami"]
          }
        }
      }
    }
    keyvaults = {
      ai_kv = {
        "Key Vault Secrets User" = {
          managed_identities = {
            lz_key = "lz_ai_level3"
            keys   = ["ai_operator_uami"]
          }
        }
      }
    }
    storage_accounts = {
      ai_stg = {
        "Storage Blob Data Contributor" = {
          managed_identities = {
            lz_key = "lz_ai_level3"
            keys   = ["ai_operator_uami"]
          }
        }
      }
    }
  }
}

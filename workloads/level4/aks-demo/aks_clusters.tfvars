aks_clusters = {
  aks_demo = {
    name                          = "aks-demo"
    resource_group_key            = "aks_demo"
    node_resource_group_name      = "aks-demo-nodes"
    dns_prefix                    = "aksdemo"
    private_cluster_enabled       = true
    sku_tier                      = "Standard"
    oidc_issuer_enabled           = true
    workload_identity_enabled     = true
    ai_toolchain_operator_enabled = true

    identity = {
      type = "SystemAssigned"
    }

    bootstrap_profile = {
      artifact_source = "Direct"
    }

    vnet = {
      lz_key = "lz_aks_level3"
      key    = "spoke_aks"
    }

    default_node_pool = {
      name                 = "system"
      vm_size              = "Standard_D4s_v5"
      subnet_key           = "aks_nodes"
      auto_scaling_enabled = true
      min_count            = 2
      max_count            = 4
      node_count           = 2
      zones                = ["1", "2", "3"]
    }

    node_pools = {
      workload = {
        name                 = "workload"
        vm_size              = "Standard_D4s_v5"
        subnet_key           = "aks_nodes"
        auto_scaling_enabled = true
        min_count            = 1
        max_count            = 5
        node_count           = 1
        zones                = ["1", "2", "3"]
      }
    }

    network_profile = {
      network_plugin      = "azure"
      network_plugin_mode = "overlay"
      outbound_type       = "userDefinedRouting"
    }

    diagnostic_profiles = {
      central_logs = {
        definition_key   = "azure_kubernetes_cluster"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

managed_identities = {
  aks_workload_uami = {
    name               = "aks-workload-uami"
    resource_group_key = "lz_aks_net"
    region             = "region1"
    isolation_scope    = "Regional"
  }
}

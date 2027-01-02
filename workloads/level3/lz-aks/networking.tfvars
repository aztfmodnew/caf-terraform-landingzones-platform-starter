vnets = {
  spoke_aks = {
    resource_group_key = "lz_aks_net"
    region             = "region1"
    vnet = {
      name                           = "spoke-aks"
      address_space                  = ["10.40.0.0/22"]
      private_endpoint_vnet_policies = "Basic"
    }
    specialsubnets = {}
    subnets = {
      aks_nodes = {
        name = "snet-aks-nodes"
        cidr = ["10.40.0.0/23"]
      }
      private_endpoints = {
        name                                          = "snet-pe"
        cidr                                          = ["10.40.2.0/24"]
        private_endpoint_network_policies             = "Disabled"
        private_link_service_network_policies_enabled = true
      }
    }
  }
}

network_security_group_definition = {
  empty_nsg = {}
}

vnet_peerings_v1 = {
  spoke_aks_to_hub = {
    name = "spoke-aks-to-hub"
    from = {
      vnet_key = "spoke_aks"
    }
    to = {
      lz_key   = "connectivity_hub_vnet"
      vnet_key = "hub_region1"
    }
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
    allow_gateway_transit        = false
    use_remote_gateways          = false
  }
}

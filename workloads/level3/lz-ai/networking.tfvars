vnets = {
  spoke_ai = {
    resource_group_key = "lz_ai_net"
    region             = "region1"
    vnet = {
      name                           = "spoke-ai"
      address_space                  = ["10.20.0.0/24"]
      private_endpoint_vnet_policies = "Basic"
    }
    specialsubnets = {}
    subnets = {
      ai_app = {
        name = "snet-ai-app"
        cidr = ["10.20.0.0/26"]
      }
      private_endpoints = {
        name                                          = "snet-ai-pe"
        cidr                                          = ["10.20.0.64/26"]
        private_endpoint_network_policies_enabled     = false
        private_link_service_network_policies_enabled = true
      }
    }
  }
}

network_security_group_definition = {
  empty_nsg = {}
}

vnet_peerings_v1 = {
  spoke_ai_to_hub = {
    name = "spoke-ai-to-hub"
    from = {
      vnet_key = "spoke_ai"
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

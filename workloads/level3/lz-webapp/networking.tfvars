# Level 3 Spoke VNet for Private Web App workloads.
# Provides a delegated subnet for App Service VNet integration and a subnet for Private Endpoints.

vnets = {
  spoke_webapp = {
    resource_group_key = "lz_webapp_net"
    region             = "region1"
    vnet = {
      name                           = "spoke-webapp"
      address_space                  = ["10.10.0.0/24"]
      private_endpoint_vnet_policies = "Basic"
    }
    specialsubnets = {}
    subnets = {
      app = {
        name = "snet-app"
        cidr = ["10.10.0.0/26"]
        delegation = {
          name               = "serverFarms"
          service_delegation = "Microsoft.Web/serverFarms"
          actions = [
            "Microsoft.Network/virtualNetworks/subnets/action"
          ]
        }
      }
      private_endpoints = {
        name                                          = "snet-pe"
        cidr                                          = ["10.10.0.64/26"]
        private_endpoint_network_policies_enabled     = false
        private_link_service_network_policies_enabled = true
      }
    }
  }
}

network_security_group_definition = {
  empty_nsg = {}
}

# Classic Hub-and-Spoke peering to level2 Hub VNet.
# If using Virtual WAN instead of Hub VNet, replace this block with virtual_hub_connections.
vnet_peerings_v1 = {
  spoke_webapp_to_hub = {
    name = "spoke-webapp-to-hub"
    from = {
      vnet_key = "spoke_webapp"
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

vnets = {
  spoke_data = {
    resource_group_key = "lz_data_net"
    region             = "region1"
    vnet = {
      name                           = "spoke-data"
      address_space                  = ["10.50.0.0/22"]
      private_endpoint_vnet_policies = "Basic"
    }
    specialsubnets = {}
    subnets = {
      dbw_public = {
        name = "snet-dbw-public"
        cidr = ["10.50.0.0/24"]
        delegation = {
          name               = "databricks-host"
          service_delegation = "Microsoft.Databricks/workspaces"
          actions = [
            "Microsoft.Network/virtualNetworks/subnets/join/action",
            "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
            "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action"
          ]
        }
      }
      dbw_private = {
        name = "snet-dbw-private"
        cidr = ["10.50.1.0/24"]
        delegation = {
          name               = "databricks-container"
          service_delegation = "Microsoft.Databricks/workspaces"
          actions = [
            "Microsoft.Network/virtualNetworks/subnets/join/action",
            "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
            "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action"
          ]
        }
      }
      private_endpoints = {
        name                                          = "snet-pe"
        cidr                                          = ["10.50.2.0/24"]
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
  spoke_data_to_hub = {
    name = "spoke-data-to-hub"
    from = {
      vnet_key = "spoke_data"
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

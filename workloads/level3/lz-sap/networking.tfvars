vnets = {
  spoke_sap = {
    resource_group_key = "lz_sap_net"
    region             = "region1"
    vnet = {
      name                           = "spoke-sap"
      address_space                  = ["10.30.0.0/22"]
      private_endpoint_vnet_policies = "Basic"
    }
    specialsubnets = {}
    subnets = {
      sap_app = {
        name    = "snet-sap-app"
        cidr    = ["10.30.0.0/24"]
        nsg_key = "sap_app_nsg"
      }
      sap_db = {
        name    = "snet-sap-db"
        cidr    = ["10.30.1.0/24"]
        nsg_key = "sap_db_nsg"
      }
      sap_netapp = {
        name = "snet-sap-netapp"
        cidr = ["10.30.2.0/24"]
        delegation = {
          name               = "netapp"
          service_delegation = "Microsoft.Netapp/volumes"
          actions = [
            "Microsoft.Network/networkinterfaces/*",
            "Microsoft.Network/virtualNetworks/subnets/join/action"
          ]
        }
      }
    }
  }
}

network_security_group_definition = {
  sap_app_nsg = {
    nsg = [
      {
        name                       = "Allow-SAP-App-From-VNet"
        priority                   = "100"
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_ranges    = ["3200-3299", "3300-3399", "3600-3699"]
        source_address_prefix      = "VirtualNetwork"
        destination_address_prefix = "10.30.0.0/24"
      }
    ]
  }
  sap_db_nsg = {
    nsg = [
      {
        name                       = "Allow-HANA-SQL-From-App-Tier"
        priority                   = "100"
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_ranges    = ["30013-30017", "30041-30044"]
        source_address_prefix      = "10.30.0.0/24"
        destination_address_prefix = "10.30.1.0/24"
      }
    ]
  }
}

vnet_peerings_v1 = {
  spoke_sap_to_hub = {
    name = "spoke-sap-to-hub"
    from = {
      vnet_key = "spoke_sap"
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

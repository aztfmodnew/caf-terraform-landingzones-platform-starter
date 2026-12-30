resource_groups = {
  lz_webapp_net = {
    name   = "lz-webapp-net"
    region = "region1"
    tags = {
      level       = "level3"
      landingzone = "lz-webapp"
    }
  }
  lz_webapp_id = {
    name   = "lz-webapp-identity"
    region = "region1"
    tags = {
      level       = "level3"
      landingzone = "lz-webapp"
    }
  }
}

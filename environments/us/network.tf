resource "panos_zone" "zones" {
  for_each = var.zones

  location = {
    vsys = {
      name = var.vsys_name
    }
  }

  name = each.key

  network = {
    layer3 = each.value == "layer3" ? [
      for k, v in var.interfaces : v.gui_interface if v.zone == each.key
    ] : null
  }
}

resource "panos_ethernet_interface" "l3" {
  for_each = var.interfaces

  location = {
    ngfw = {}
  }

  name    = each.value.gui_interface
  comment = each.value.comment

  layer3 = {
    ips = [
      {
        name = each.value.ip_cidr
      }
    ]
  }
}

resource "panos_virtual_router" "vr_01" {
  location = {
    ngfw = {}
  }

  name = var.virtual_router_name
  interfaces = [
    for iface in var.interfaces : iface.gui_interface
  ]

  depends_on = [panos_ethernet_interface.l3]
}

resource "panos_virtual_router_static_route_ipv4" "default_route" {
  location = {
    ngfw = {}
  }

  name        = "default-route-0.0.0.0-0"
  destination = "0.0.0.0/0"

  nexthop = {
    ip_address = var.fw_gateway
  }

  depends_on = [panos_virtual_router.vr_01]
}
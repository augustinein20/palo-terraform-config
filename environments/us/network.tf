resource "panos_zone" "zones" {
  for_each = var.zones

  location = {
    vsys = {
      name = var.vsys_name
    }
  }

  name = each.key
}

resource "terraform_data" "ethernet_interfaces" {
  for_each = var.interfaces

  triggers_replace = [
    timestamp()
  ]

  input = each.value

  provisioner "local-exec" {
    command = <<-EOT
      set -e
      API_KEY=$(curl -sk "https://$${PANOS_HOSTNAME}/api/?type=keygen&user=$${PANOS_USERNAME}&password=$${PANOS_PASSWORD}" | sed -n 's:.*<key>\(.*\)</key>.*:\1:p')
      test -n "$${API_KEY}"

      XPATH="/config/devices/entry[@name='localhost.localdomain']/network/interface/ethernet/entry[@name='${each.value.gui_interface}']"
      ELEMENT="<layer3><ip><entry name='${each.value.ip_cidr}'/></ip></layer3><comment>${each.value.comment}</comment>"

      RESP=$(curl -sk -G "https://$${PANOS_HOSTNAME}/api/" \
        --data-urlencode "type=config" \
        --data-urlencode "action=set" \
        --data-urlencode "xpath=$${XPATH}" \
        --data-urlencode "element=$${ELEMENT}" \
        --data-urlencode "key=$${API_KEY}")
      echo "$${RESP}"
      echo "$${RESP}" | grep -q 'status="success"'

      ZONE_XPATH="/config/devices/entry[@name='localhost.localdomain']/vsys/entry[@name='${var.vsys_name}']/zone/entry[@name='${each.value.zone}']/network/layer3"
      ZONE_RESP=$(curl -sk -G "https://$${PANOS_HOSTNAME}/api/" \
        --data-urlencode "type=config" \
        --data-urlencode "action=set" \
        --data-urlencode "xpath=$${ZONE_XPATH}" \
        --data-urlencode "element=<member>${each.value.gui_interface}</member>" \
        --data-urlencode "key=$${API_KEY}")
      echo "$${ZONE_RESP}"
      echo "$${ZONE_RESP}" | grep -q 'status="success"'
    EOT
  }

  depends_on = [panos_zone.zones]
}

resource "panos_virtual_router" "vr_01" {
  location = {
    ngfw = {}
  }

  name = var.virtual_router_name
  interfaces = [
    for iface in var.interfaces : iface.gui_interface
  ]

  depends_on = [terraform_data.ethernet_interfaces]
}

resource "panos_virtual_router_static_route_ipv4" "default_route" {
  location = {
    ngfw = {}
  }

  name           = "default-route-0.0.0.0-0"
  virtual_router = panos_virtual_router.vr_01.name
  destination    = "0.0.0.0/0"
  interface      = var.interfaces["eth1_1"].gui_interface

  nexthop = {
    ip_address = var.fw_gateway
  }

  depends_on = [panos_virtual_router.vr_01]
}
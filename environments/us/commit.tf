# Requires Terraform 1.14+ for provider Actions (panos_commit)
resource "terraform_data" "base_build_trigger" {
  input = {
    fw_name = var.fw_name
    vr_name = var.virtual_router_name
  }

  depends_on = [
    panos_zone.zones,
    panos_ethernet_interface.l3,
    panos_virtual_router.vr_01,
    panos_virtual_router_static_route_ipv4.default_route
  ]
}
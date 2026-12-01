resource "terraform_data" "panos_commit_now" {
  triggers_replace = [
    timestamp()
  ]

  provisioner "local-exec" {
    command = <<-EOT
      set -e
      API_KEY=$(curl -sk "https://$${PANOS_HOSTNAME}/api/?type=keygen&user=$${PANOS_USERNAME}&password=$${PANOS_PASSWORD}" | sed -n 's:.*<key>\(.*\)</key>.*:\1:p')
      test -n "$${API_KEY}"
      RESPONSE=$(curl -sk -G "https://$${PANOS_HOSTNAME}/api/" \
        --data-urlencode "type=commit" \
        --data-urlencode "cmd=<commit></commit>" \
        --data-urlencode "key=$${API_KEY}")
      echo "$${RESPONSE}"
      echo "$${RESPONSE}" | grep -q 'status="success"'
    EOT
  }

  depends_on = [
    panos_zone.zones,
    terraform_data.ethernet_interfaces,
    panos_virtual_router.vr_01,
    panos_virtual_router_static_route_ipv4.default_route
  ]
}
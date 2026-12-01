fw_name       = "US-FW-1"
fw_ip_address = "192.168.1.15"
fw_netmask    = "255.255.255.0"
fw_gateway    = "192.168.1.1"

dns_primary   = "8.8.8.8"
dns_secondary = "4.2.2.2"
ntp_server    = "pool.ntp.org"

virtual_router_name = "VR-01"
vsys_name           = "vsys1"

zones = {
  US_DMZ   = "layer3"
  US_LAN   = "layer3"
  US_RED   = "layer3"
  US_WAN   = "layer3"
  US_GREEN = "layer3"
}

interfaces = {
  eth1_1 = {
    gui_interface = "ethernet1/1"
    vm_interface  = "ethernet4"
    vmnet         = "VMnet0"
    mac_address   = "00:0c:29:e4:83:99"
    ip_cidr       = "192.168.1.115/24"
    zone          = "US_WAN"
    comment       = "US_WAN | ethernet4 | VMnet0 | 00:0c:29:e4:83:99"
  }
  eth1_2 = {
    gui_interface = "ethernet1/2"
    vm_interface  = "ethernet5"
    vmnet         = "VMnet2"
    mac_address   = "00:0c:29:e4:83:a3"
    ip_cidr       = "10.10.20.15/24"
    zone          = "US_GREEN"
    comment       = "US_GREEN | ethernet5 | VMnet2 | 00:0c:29:e4:83:a3"
  }
  eth1_3 = {
    gui_interface = "ethernet1/3"
    vm_interface  = "ethernet0"
    vmnet         = "VMnet7"
    mac_address   = "00:0c:29:e4:83:71"
    ip_cidr       = "172.16.10.15/24"
    zone          = "US_DMZ"
    comment       = "US_DMZ | ethernet0 | VMnet7 | 00:0c:29:e4:83:71"
  }
  eth1_4 = {
    gui_interface = "ethernet1/4"
    vm_interface  = "ethernet1"
    vmnet         = "VMnet1"
    mac_address   = "00:0c:29:e4:83:7b"
    ip_cidr       = "10.10.10.15/24"
    zone          = "US_LAN"
    comment       = "US_LAN | ethernet1 | VMnet1 | 00:0c:29:e4:83:7b"
  }
  eth1_5 = {
    gui_interface = "ethernet1/5"
    vm_interface  = "ethernet2"
    vmnet         = "VMnet4"
    mac_address   = "00:0c:29:e4:83:85"
    ip_cidr       = "192.168.10.15/24"
    zone          = "US_RED"
    comment       = "US_RED | ethernet2 | VMnet4 | 00:0c:29:e4:83:85"
  }
}
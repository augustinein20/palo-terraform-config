variable "fw_name" {
  description = "Firewall hostname"
  type        = string
}

variable "fw_ip_address" {
  description = "Firewall management IP address"
  type        = string
}

variable "fw_netmask" {
  description = "Firewall management netmask"
  type        = string
}

variable "fw_gateway" {
  description = "Firewall management / default gateway IP"
  type        = string
}

variable "dns_primary" {
  description = "Primary DNS server IP"
  type        = string
}

variable "dns_secondary" {
  description = "Secondary DNS server IP"
  type        = string
}

variable "ntp_server" {
  description = "NTP server"
  type        = string
}

variable "virtual_router_name" {
  description = "Target virtual router name"
  type        = string
}

variable "vsys_name" {
  description = "Target virtual system name"
  type        = string
  default     = "vsys1"
}

variable "zones" {
  description = "Map of security zone names to zone mode"
  type        = map(string)
}

variable "interfaces" {
  description = "Layer 3 interfaces for US-FW-1"
  type = map(object({
    gui_interface = string
    vm_interface  = string
    vmnet         = string
    mac_address   = string
    ip_cidr       = string
    zone          = string
    comment       = string
  }))
}
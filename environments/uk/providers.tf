terraform {
  required_version = ">= 1.8.0"

  required_providers {
    panos = {
      source  = "PaloAltoNetworks/panos"
      version = "2.0.15"
    }
  }
}

provider "panos" {
  protocol                = "https"
  port                    = 443
  skip_verify_certificate = true
}
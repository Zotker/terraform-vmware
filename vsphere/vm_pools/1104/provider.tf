terraform {
  required_providers {
    vsphere = {
      source  = "local/vmware/vsphere"
      version = "2.15.0"
    }
  }
  backend "http" {}
}

provider "vsphere" {
  # Доменные учетки указываются через "MyDomain\\MyUser"
  user = var.connection_user
  password = var.connection_password
  vsphere_server = var.connection_address

  allow_unverified_ssl = true
}

variable "connection_address" {
  description = "vSphere address"
  type = string
  sensitive = true
}

variable "connection_user" {
  description = "vSphere username"
  type = string
  sensitive = true
}

variable "connection_password" {
  description = "vSphere username password"
  type = string
  sensitive = true
}
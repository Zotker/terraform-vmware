variable "vm_datacenter" {
  description = "Name of datacenter"
  type = string
}

variable "vm_datastore" {
  description = "Name of datastore"
  type = string
}

variable "vm_resource_pool" {
  description = "Path to resource pool"
  type = string
}

#variable "vm_host" {
#  description = "Host address"
#  type = string
#}

variable "vm_vlan" {
  description = "VLAN"
  type = string
}

variable "vm_template" {
  description = "Template of virtual machine"
  type = string
}

variable "vms" {
  type = map(object({
    cpu      = number
    memory   = number
    disk     = number
    hostname = string
    dhcp     = bool
    ip       = optional(string)
    gateway  = optional(string)
    dns      = optional(list(string), [])

    users = list(object({
      name     = string
      password = optional(string)
      lock_passwd = optional(bool)
      ssh_key  = optional(list(string), [])
      sudo     = optional(string, "ALL=(ALL) NOPASSWD:ALL")
      shell    = optional(string, "/bin/bash")
    }))
  }))
}
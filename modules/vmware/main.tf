# В какой датацентр будет развернута ВМ
data "vsphere_datacenter" "dc" {
  name = var.vm_datacenter
}

# В какой датастор будет развернута ВМ
data "vsphere_datastore" "datastore" {
  name = var.vm_datastore
  datacenter_id = data.vsphere_datacenter.dc.id
}

# В какой ресурс пул будет развернута ВМ
data "vsphere_resource_pool" "pool" {
  name          = var.vm_resource_pool
  datacenter_id = data.vsphere_datacenter.dc.id
}

## На каком хосте будет развернута
## Требуется если нет кластера. В ином случае для размещения достаточно информации о datastore и resource_pool
#data "vsphere_host" "host" {
#  name = var.vm_host
#  datacenter_id = data.vsphere_datacenter.dc.id
#}

# Какой VLAN
data "vsphere_network" "network" {
  name = var.vm_vlan
  datacenter_id = data.vsphere_datacenter.dc.id
}

# Какой темплейт
data "vsphere_virtual_machine" "template" {
  name = var.vm_template
  datacenter_id = data.vsphere_datacenter.dc.id
}

# Передача характристик ВМ и cloud-init
resource "vsphere_virtual_machine" "vm" {
  for_each = var.vms

  name = each.key
  resource_pool_id = data.vsphere_resource_pool.pool.id
  datastore_id = data.vsphere_datastore.datastore.id

  num_cpus = each.value.cpu
  memory = each.value.memory
  guest_id = data.vsphere_virtual_machine.template.guest_id

  firmware = "efi"

  network_interface {
    network_id = data.vsphere_network.network.id
  }

  disk {
    label = "disk0"
    size = each.value.disk
  }

  clone {
    template_uuid = data.vsphere_virtual_machine.template.id
  }

  extra_config = {
  "guestinfo.userdata" = base64encode(templatefile("${path.module}/user-data.tpl", {
    hostname = each.value.hostname
    users    = each.value.users
    }))
    "guestinfo.userdata.encoding" = "base64"
  "guestinfo.metadata" = base64encode(templatefile("${path.module}/metadata.tpl", {
    dhcp    = each.value.dhcp
    ip      = try(each.value.ip, "")
    gateway = try(each.value.gateway, "")
    dns     = try(each.value.dns, [])
  }))
    "guestinfo.metadata.encoding" = "base64"
  }
}
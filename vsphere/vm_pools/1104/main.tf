module "vmware" {
    source = "../../../modules/vmware"

    vm_datacenter = "DATACENTER"
    vm_datastore = "vsanDatastore"
    vm_resource_pool = "Cluster_v1/Resources/VM pools/1104"
    vm_vlan = "1104"
    vm_template = "template-ubuntu2204-cloudinit"

    vms = {
      "vm-name-bbb-aaa" = {
        cpu      = 2
        memory   = 4096
        disk     = 50
        hostname = "vm-name-bbb.local"
        dhcp     = true
        ip       = null
        gateway  = null
        dns      = []
        users = [
          {
            name     = "root"
            ssh_key  = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6"
            ]
            shell    = "/bin/bash"
          },
          {
            name     = "user"
            password = "$6$/LIkjHHpxwm0KUQl$VK0.cPyEksKBH0exZ/CSq3Ln05f3YOUHqi9bIys5N6JjL.scWUXeP6zH4gt.3BWuQT3dadAU1NKHbKfWeXAUl/"
            lock_passwd = false
            ssh_key  = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6"
            ]            
            sudo     = "ALL=(ALL) NOPASSWD:ALL"
            shell    = "/bin/bash"
          }
        ]
      }
    }
}
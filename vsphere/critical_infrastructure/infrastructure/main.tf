module "vmware" {
    source = "../../../modules/vmware"

    vm_datacenter = "DATACENTER"
    vm_datastore = "vsanDatastore"
    vm_resource_pool = "Cluster_v1/Resources/Critical Infrastructure/Infrastructure"
    vm_vlan = "1100"
    vm_template = "template-ubuntu2204-cloudinit"

    vms = {
      vm-name-aaa = {
        cpu      = 1
        memory   = 2048
        disk     = 20
        hostname = "vm-name-aaa.local"
        dhcp     = false
        ip       = "1.1.1.1"
        gateway  = "1.1.1.1"
        dns      = ["1.1.1.1", "1.1.1.1"]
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
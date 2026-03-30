module "vmware" {
    source = "../modules/vmware"

    vm_datacenter = "DATACENTER"
    vm_datastore = "vsanDatastore"
    vm_resource_pool = "Cluster_v1/Resources/VM pools/1104"
    vm_vlan = "1100"
    vm_template = "template-ubuntu2204-cloudinit"

    vms = {
      inf-1 = {
        cpu      = 2
        memory   = 4096
        disk     = 20
        hostname = "inf-1.local"
        dhcp     = false
        ip       = "1.1.1.1"
        gateway  = "1.1.1.1"
        dns      = ["1.1.1.1", "1.1.1.1"]
        users = [
          {
            name     = "root"
            ssh_key  = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6TESTTEST",
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6"
            ]
            shell    = "/bin/bash"
          },
          {
            name     = "inf-1"
            password = "$6$2LIN7xk.IHr39MSL$lyP3GwesdjXPtV3lzfGuuwy5kO4V/WBkQ8nDom5hCT8fch1C5H2cHrHMEGSJOKO13CsGAeBLObdOxrBiUTYx30"
            lock_passwd = false
            ssh_key  = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6TESTTEST",
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6"
            ]            
            sudo     = "ALL=(ALL) NOPASSWD:ALL"
            shell    = "/bin/bash"
          }
        ]
      },
      inf-2 = {
        cpu      = 4
        memory   = 4096
        disk     = 40
        hostname = "inf-2.local"
        dhcp     = false
        ip       = "1.1.1.1"
        gateway  = "1.1.1.1"
        dns      = ["1.1.1.1", "11.1.1.1"]
        users = [
          {
            name     = "root"
            ssh_key  = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6TESTTEST",
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6"
            ]
            shell    = "/bin/bash"
          },
          {
            name     = "devops"
            password = "$6$2LIN7xk.IHr39MSL$lyP3GwesdjXPtV3lzfGuuwy5kO4V/WBkQ8nDom5hCT8fch1C5H2cHrHMEGSJOKO13CsGAeBLObdOxrBiUTYx30"
            lock_passwd = false
            ssh_key  = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6TESTTEST",
              "ssh-ed25519 test01test01test01test01test01",
              "ssh-ed25519 test02test0test0test0test0test0",
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPyDtDahPmJtSVbWvcQGYeAhrTQI5S+OeKG840JEaD6"
            ]
            sudo     = "ALL=(ALL) NOPASSWD:ALL"
            shell    = "/bin/bash"
          }
        ]
      }
    }
}
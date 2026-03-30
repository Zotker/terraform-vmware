#cloud-config

# hostname
preserve_hostname: false
create_hostname_file: true
fqdn: ${hostname}
manage_etc_hosts: true
ssh_pwauth: true

# user
users:
%{ for user in users ~}
  - name: ${user.name}
%{ if user.password != null ~}
    passwd: ${user.password}
%{ endif ~}
%{ if user.lock_passwd != null ~}
    lock_passwd: ${user.lock_passwd}
%{ endif ~}
%{ if user.sudo != null ~}
    sudo: ${user.sudo}
%{ endif ~}
%{ if user.shell != null ~}
    shell: ${user.shell}
%{ endif ~}
%{ if length(user.ssh_key) > 0 ~}
    ssh_authorized_keys:
%{ for key in user.ssh_key ~}
      - ${key}
%{ endfor ~}
%{ endif ~}
%{ endfor ~}

growpart:
  mode: auto
  devices: ['/dev/sda3']

resize_rootfs: false

runcmd:
  - [ bash, -c, "pvresize /dev/sda3" ]
  - [ bash, -c, "lvextend -l +100%FREE /dev/mapper/root--vg-root--lv" ]
  - [ bash, -c, "resize2fs /dev/mapper/root--vg-root--lv" ]

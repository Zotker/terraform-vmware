# network
network:
  version: 2
  ethernets:
    lan0:
      match:
        name: "e*"
%{ if dhcp ~}
      dhcp4: true
%{ else ~}
      dhcp4: false
      addresses:
        - ${ip}/24
      nameservers:
        addresses: ${jsonencode(dns)}
      routes:
        - to: default
          via: ${gateway}
%{ endif ~}
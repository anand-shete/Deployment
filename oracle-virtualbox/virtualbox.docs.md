# References

[Oracle virtualbox documentation](https://docs.oracle.com/en/virtualization/virtualbox/7.1/user/index.html)

## Hypervisors

Hypervisor is software that lets you run multiple virtual machines on one physical computer.

### Type I

- Type 1 (bare-metal) hypervisor runs directly on the physical hardware
- Has no host operating system layer, so it runs native to host inside sandbox
- High security and performace compared to Type II hypervisors

Example: Virtual Manager, VMware ESXi, Kernel-based Virtual machine, etc.

### Type II

- A Type 2 (hosted) hypervisor runs as an application on top of an existing operating system
- It relies on the host system to reach hardware

Example: Oracle Virtualbox, VMware Workstation

## Network Address Translation (NAT)

In NAT mode, your VirtualBox host acts like a router for your VM. The VM gets a private IP address within a separate virtual network managed by VirtualBox. When your VM sends traffic to the internet or your local network, VirtualBox translates the VM's private IP address to your host machine's IP address. This means all traffic appears to originate from your host.
Note that when using NAT, The host cannot directly connect to the VM using its IP address unless you set up port forwarding rules. If you do that, VirtualBox's built-in DHCP server assigns a private IP address to your VM, typically in the 10.0.2.x range, which you can connect to using localhost as the `<VM_IP_ADDRESS>`

## Bridged Adapter

When a VirtualBox VM is configured with a Bridged Adapter, it acts like an independent physical machine on your local network. This means the VM's virtual network adapter connects directly to your host machine's physical network adapter, allowing it to communicate with other devices on the network and receive its own IP address from the network's DHCP server. This setup allows for full network integration and visibility, making the VM suitable for various tasks like development and testing.
Note: If you want security, go with NAT. However, if you're aiming to simulate a cloud environment like GCP, where each instance has its own directly accessible IP address and functions as a distinct server, then Bridged Adapter is indeed the preferred choice provided you handle the security part well by exposing only necessary ports, etc.

## Uncomplicated FireWall (UFW)

Uncomplicated Firewall is a tool to allow access to only the necessary ports on a machine, and it's often the recommended and simplest method. UFW is a user-friendly frontend for iptables, the Linux kernel's built-in firewall system. It's designed to simplify firewall configuration, and is the default choice for Ubuntu users.
Note that cloud providers do not rely on UFW or other host-based firewalls for the primary layer of network security. Instead, they implement their own, powerful network security constructs at the infrastructure level.

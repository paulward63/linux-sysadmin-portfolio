# Linux Networking and SSH

## Linux System Administrator Apprenticeship

### Objective

Develop practical Linux networking and remote
administration skills using two Rocky Linux servers.

The training covers:

- Network interfaces and IP addressing
- Private networking with VirtualBox and Vagrant
- Network connectivity testing
- SSH remote administration
- SSH public-key authentication
- Troubleshooting connectivity problems

## 1. Training Environment

Host operating system: Ubuntu Linux
Virtualisation: VirtualBox and Vagrant
Guest operating systems: Rocky Linux 9

### Virtual Machines

| Server | IP Address | Purpose |
|--------|------------|---------|
| admin01 | 10.50.60.10 | Administration server |
| web01 | 10.50.60.11 | Apache web server |

Both virtual machines use a private network
for communication between the servers.

Each VM also has a NAT interface for external
network access.

## 2. Network Interfaces

Linux provides several commands for examining
network interfaces and IP addresses.

### Useful Commands

    ip a
    ip -br addr
    ip route
    hostname
    hostname -I

The ip command provides information about
network interfaces, addresses and routing.

During training, I investigated two interfaces:

- enp0s3: NAT network interface
- enp0s8: Private network interface

The private interface allows the two Rocky
Linux servers to communicate using their
10.50.60.x addresses.

## 3. Testing Network Connectivity

### Essential Commands

    ping -c 4 10.50.60.11
    ip route get 10.50.60.11
    ss -tlnp

These commands help investigate connectivity,
routing and listening network services.

### Practical Results

From admin01, I tested connectivity to web01.

- Destination: 10.50.60.11
- Interface: enp0s8
- Packets transmitted: 4
- Packets received: 4
- Packet loss: 0%
- Average round-trip time: 0.425 ms

The results confirmed successful ICMP connectivity
between the two Rocky Linux servers.

## 4. SSH Remote Administration

SSH provides encrypted remote access to Linux systems.

The default SSH server port is TCP 22.

### Connecting to a Remote Server

    ssh vagrant@10.50.60.11

### Connecting Using an SSH Alias

    ssh web01

An SSH configuration file can specify the hostname,
username and private key for a particular server.

Example:

    Host web01
        HostName 10.50.60.11
        User vagrant
        IdentityFile ~/.ssh/lab_admin_new_ed25519
        IdentitiesOnly yes

## 5. SSH Public-Key Authentication

SSH public-key authentication uses a key pair.

- Private key: Remains on the client.
- Public key: Installed on the remote server.
- authorized_keys: Lists public keys permitted to log in.

A private key may also be protected by a passphrase.

### Useful SSH Commands

    ls -la ~/.ssh/
    ssh-keygen -lf ~/.ssh/lab_admin_new_ed25519.pub
    ssh -v web01

The -v option enables verbose SSH debugging.

### Practical Experience

I configured SSH authentication between admin01
and web01.

During troubleshooting, I verified the SSH
configuration, compared public-key fingerprints
and examined verbose authentication messages.

The final connection succeeded using public-key
authentication.

## 6. Troubleshooting Principles

A structured approach to Linux networking includes:

1. Check network interfaces and IP addresses.
2. Examine the routing table.
3. Test connectivity using ping.
4. Check the required network service.
5. Investigate authentication separately.
6. Apply corrections only when justified.
7. Repeat the original test to verify success.

These techniques were applied during practical
training using two Rocky Linux 9 virtual machines.

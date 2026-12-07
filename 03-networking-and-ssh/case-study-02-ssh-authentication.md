# Case Study 02 — Troubleshooting SSH Public-Key Authentication

## Linux System Administrator Apprenticeship

**Environment:** Rocky Linux 9, VirtualBox and Vagrant

**Source server:** admin01 — 10.50.60.10

**Destination server:** web01 — 10.50.60.11

## 1. Problem

An SSH connection from `admin01` to `web01` failed with an authentication error.

The initial command was:

`ssh vagrant@10.50.60.11`

The server requested the remote account password, and authentication failed.

## 2. Network Investigation

The following commands were used:

```bash
ip -br addr
ip route
ip route get 10.50.60.11
ping -c 4 10.50.60.11
```

Results:

- Both network interfaces were UP.
- Traffic to web01 used the private interface `enp0s8`.
- Four ICMP packets were transmitted and received.
- Packet loss was 0%.
- Average round-trip time was 0.425 ms.

The underlying network connection was functioning correctly.

## 3. SSH Configuration Investigation

The SSH configuration on admin01 was examined:

```bash
cat ~/.ssh/config
```

It contained:

```text
Host web01
    HostName 10.50.60.11
    User vagrant
    IdentityFile ~/.ssh/lab_admin_new_ed25519
    IdentitiesOnly yes
```

This configuration selects a specific private key when connecting using the hostname alias `web01`.

## 4. Public-Key Verification

The public-key fingerprint was examined using:

```bash
ssh-keygen -lf ~/.ssh/lab_admin_new_ed25519.pub
```

The authorised public keys on web01 were examined using:

```bash
ssh-keygen -lf ~/.ssh/authorized_keys
```

The required fingerprint was present on both servers.

The private key was also successfully unlocked and its corresponding public key derived.

## 5. SSH Debugging

Verbose SSH debugging was enabled:

```bash
ssh -v -o PreferredAuthentications=publickey web01
```

The debug output confirmed:

- The client offered the configured private key.
- The server accepted the corresponding public key.
- Authentication completed successfully using public-key authentication.

## 6. Verification

The SSH connection was repeated using:

```bash
ssh web01
hostname
```

The connection succeeded and the destination hostname was confirmed as `web01`.

**Result: SSH public-key authentication verified successfully.**

## 7. Lessons Learned

- Network connectivity and SSH authentication are separate troubleshooting areas.
- SSH configuration aliases determine which connection settings are applied.
- Public-key fingerprints can be compared without revealing private keys.
- Private-key passphrases are different from remote account passwords.
- `ssh -v` provides valuable authentication debugging information.
- Configuration should be investigated before generating replacement keys.
- A successful connection should be verified using the normal SSH command.

## 8. Outcome

Successfully investigated an SSH authentication failure and confirmed secure public-key authentication between two Rocky Linux servers without replacing keys or weakening security.

The exact cause of the earlier failed passphrase-based attempt was not conclusively established.

# Security Audit 01 — Firewall Hardening

**Module:** 06 — Linux Security and Hardening  
**Server:** web01  
**Operating System:** Rocky Linux 9  
**Environment:** VirtualBox / Vagrant Home Lab  
**Audit Date:** 10 December 2026

## 1. Objective

Examine the firewall configuration of the Apache web server, identify unnecessary network permissions, make a controlled security change, and verify that essential services remain accessible.

## 2. Environment

The lab consists of two Rocky Linux virtual machines:

| Server | IP Address | Purpose |
|---|---|---|
| admin01 | 10.50.60.10 | Administration and remote testing |
| web01 | 10.50.60.11 | Apache HTTP web server |

The servers communicate through a private VirtualBox network.

## 3. Initial Security Assessment

The following commands were used to investigate the firewall:

```bash
sudo systemctl status firewalld --no-pager
sudo firewall-cmd --get-active-zones
sudo firewall-cmd --zone=public --list-all
```

**Findings:**

- `firewalld` was enabled and active.
- Both `enp0s3` and `enp0s8` belonged to the `public` zone.
- Permitted services were `cockpit`, `dhcpv6-client`, `http` and `ssh`.
- No additional ports were listed under the zone's `ports` setting.

## 4. Investigation of Cockpit

Cockpit was permitted through the firewall, although it was not required for the current Apache lab.

The following checks were performed:

```bash
sudo ss -tlnp | grep :9090
systemctl status cockpit.socket --no-pager
```

The port check found no TCP listener on port 9090.

The Cockpit socket unit was installed but disabled and inactive.

Both runtime and permanent firewall configurations were checked:

```bash
sudo firewall-cmd --zone=public --query-service=cockpit
sudo firewall-cmd --permanent --zone=public --query-service=cockpit
```

Both commands returned `yes`.

**Assessment:** The Cockpit firewall permission was unnecessary for the server's current role and could be removed to reduce potential network exposure.

## 5. Security Hardening Performed

The Cockpit permission was removed from the runtime configuration:

```bash
sudo firewall-cmd --zone=public --remove-service=cockpit
```

The permanent configuration was updated:

```bash
sudo firewall-cmd --permanent --zone=public --remove-service=cockpit
```

Both commands returned `success`.

The removal was verified:

```bash
sudo firewall-cmd --zone=public --query-service=cockpit
sudo firewall-cmd --permanent --zone=public --query-service=cockpit
```

Both commands returned `no`.

## 6. Post-Change Verification

The permitted services were checked:

```bash
sudo firewall-cmd --zone=public --list-services
```

Result:

```text
dhcpv6-client http ssh
```

Apache connectivity was tested remotely from `admin01`:

```bash
curl -I http://10.50.60.11
```

**Result:** HTTP 200 OK.

SSH connectivity was also tested:

```bash
ssh web01
```

After entering the SSH private-key passphrase, authentication succeeded and a shell session was established on `web01`.

An earlier unsuccessful SSH login attempt was also observed. Verbose SSH diagnostics confirmed that the server accepted the configured public key before successful authentication.

## 7. Security Principles Demonstrated

- **Least privilege:** Remove unnecessary network permissions.
- **Configuration management:** Understand runtime and permanent firewall settings.
- **Change verification:** Confirm that security changes have the intended effect.
- **Service availability:** Ensure essential HTTP and SSH access remains functional.
- **Troubleshooting:** Use SSH verbose diagnostics to investigate authentication problems.

## 8. Conclusion

The security audit identified an unnecessary Cockpit firewall permission on `web01`.

The permission was successfully removed from both runtime and permanent configurations.

Subsequent testing confirmed that Apache continued responding with HTTP 200 OK and remote SSH administration remained available.

**Outcome:** Firewall configuration hardened without disrupting the required web and administration services.

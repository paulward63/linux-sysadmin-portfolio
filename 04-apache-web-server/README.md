
# Apache Web Server Administration

## Project Overview

This project documents practical Apache HTTP Server administration and troubleshooting exercises completed in my Linux home laboratory.

The aim is to develop confidence in managing web services, investigating faults and safely applying configuration changes.

## Laboratory Environment

- Server: `web01`
- Administration machine: `admin01`
- Virtualisation: Vagrant-managed virtual machines
- Service manager: systemd
- Web server: Apache HTTP Server (`httpd`)

## Skills Practised

- Checking service status using `systemctl`
- Starting, stopping and restarting Apache
- Reloading Apache configuration
- Examining service logs using `journalctl`
- Testing Apache configuration syntax
- Backing up and restoring configuration files
- Verifying successful HTTP responses

## Troubleshooting Exercise: Apache Not Running

During a laboratory exercise, I discovered that the Apache service was inactive.

I investigated the service status and journal entries, restarted the service and confirmed that the web server was responding successfully.

### Commands Used

```bash
sudo systemctl status httpd
sudo journalctl -u httpd
sudo systemctl restart httpd
sudo systemctl status httpd
```

### Verification

The web server subsequently returned HTTP status code `200`, confirming a successful HTTP response.

## Configuration Management

I also practised restoring an Apache configuration from a backup and validating the restored configuration before reloading the service.

```bash
sudo apachectl -t
sudo systemctl reload httpd
```

The configuration test returned `Syntax OK`.

## Lessons Learned

- Check service status before making changes.
- Use journal logs to investigate unexpected behaviour.
- Validate configuration syntax before reloading Apache.
- Keep backup copies of important configuration files.
- Verify that the service is working after making changes.

## Next Steps

- Document a complete Apache configuration backup and restore procedure.
- Explore virtual hosts and website configuration.
- Investigate Apache access and error logs.
- Develop Bash scripts for service health checks.
  
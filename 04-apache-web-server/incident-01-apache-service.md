
# Incident 01 — Apache HTTP Server Not Running

## 1. Incident Summary

**Server:** web01  
**Service:** Apache HTTP Server (httpd)  
**Environment:** Linux training laboratory  
**Status:** Resolved

During a practical Linux administration exercise, the Apache HTTP Server was found to be inactive.

The objective was to investigate the service status, examine available diagnostic information and restore normal web server operation.

## 2. Initial Investigation

The following command was used to examine the service:

```bash
sudo systemctl status httpd
```

The service status indicated:

```text
Active: inactive (dead)
```

This established that Apache was not running.

## 3. Log Investigation

The systemd journal was examined using:

```bash
sudo journalctl -u httpd
```

The journal indicated that the Apache service had stopped.

The precise reason for the service stopping was not conclusively established during the exercise.

## 4. Corrective Action

The Apache service was restarted:

```bash
sudo systemctl restart httpd
```

The service status was then checked again:

```bash
sudo systemctl status httpd
```

Apache was confirmed to be running.

## 5. Verification

An HTTP request was made to verify that the web server was responding.

The server returned:

```text
HTTP 200 OK
```

This confirmed a successful HTTP response following the restart.

## 6. Root Cause

**Root cause: Not conclusively established.**

The available observations confirmed that the service was inactive and that restarting it restored functionality.

Further investigation would be required to determine why the service stopped.

## 7. Lessons Learned

- Check service status before attempting corrective action.
- Examine journal entries for diagnostic information.
- Distinguish between restoring service and identifying the underlying cause.
- Verify service functionality after making changes.
- Record troubleshooting steps for future reference.

## 8. Future Improvements

- Investigate Apache error logs.
- Examine service restart policies.
- Introduce automated service monitoring.
- Develop a Bash script to check Apache availability.

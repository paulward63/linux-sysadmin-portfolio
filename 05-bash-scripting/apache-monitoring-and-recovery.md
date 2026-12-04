
# Apache Web Server Monitoring and Automated Recovery

## 1. Project Overview

This project demonstrates the implementation of an automated monitoring and recovery system for an Apache HTTP web server running on Rocky Linux 9.

The objective was to develop practical Linux system administration skills by combining Bash scripting, cron scheduling, systemd service management, HTTP health checks and troubleshooting.

### Project Objectives

- Monitor the Apache HTTP service using a Bash script.
- Verify that the web server responds with HTTP 200.
- Record monitoring results in a timestamped log file.
- Schedule automated checks every five minutes using cron.
- Configure systemd to restart Apache following unexpected failures.
- Test successful operation and different failure conditions.
- Investigate service activity using systemd journals and Linux log files.

### Lab Environment

| Component | Configuration |
|-----------|---------------|
| Host operating system | Ubuntu 26.10 |
| Virtualisation | VirtualBox and Vagrant |
| Web server | web01 - Rocky Linux 9 |
| Administration server | admin01 - Rocky Linux 9 |
| Web server software | Apache HTTP Server (httpd) |
| Monitoring language | Bash |
| Task scheduling | cron |
| Service management | systemd |

All configuration changes and failure simulations were performed within an isolated Linux training environment.


## 2. Bash Monitoring Script

### Purpose

A Bash script was developed to monitor both the Apache HTTP service and the website it serves.

The script is located on web01 at:

`/home/vagrant/scripts/apache-check.sh`

It performs two health checks:

1. Checks whether the Apache service is active using systemctl.
2. Checks whether the local website returns HTTP status 200 using curl.

The script records timestamped results in:

`/home/vagrant/scripts/apache-monitor.log`

### Monitoring Logic

The script uses Bash conditional statements to distinguish between three possible outcomes:

| Condition | Result | Exit Code |
|-----------|--------|-----------|
| Apache active and HTTP 200 | SUCCESS | 0 |
| Apache inactive | Service warning | 1 |
| Apache active but HTTP not 200 | HTTP warning | 1 |

### Key Linux Commands

`systemctl is-active --quiet httpd`

Checks whether Apache is running without displaying normal status output.

`curl -s --max-time 5 -o /dev/null -w "%{http_code}" http://localhost`

Requests the local website, discards the response body and captures the HTTP status code.

`tee -a "$LOGFILE"`

Displays the monitoring result and appends it to the log file.

### Bash Concepts Practised

- Variables and command substitution using `$()`
- Conditional statements using if, elif, else and fi
- Logical AND using `&&`
- Logical NOT using `!`
- String comparisons using `[ ... ]`
- Exit codes to indicate success or failure
- Timestamp generation using date
- Logging using pipes and tee
- Syntax validation using `bash -n`

### Script Validation

Before executing the modified script, its syntax was checked using:

`bash -n ~/scripts/apache-check.sh`

The command completed without errors.

A manual execution then returned:

`SUCCESS: Apache running, HTTP 200`

The script also returned exit status 0, confirming successful execution.


## 3. Automated Monitoring with Cron

### Purpose

Cron was configured on web01 to execute the Apache monitoring script automatically every five minutes.

This removes the need for an administrator to run the script manually.

### Cron Configuration

The vagrant user's crontab was edited using:

`crontab -e`

The following entry was added:

```cron
*/5 * * * * /home/vagrant/scripts/apache-check.sh
```

The five fields represent:

| Field | Value | Meaning |
|-------|-------|---------|
| Minute | */5 | Every five minutes |
| Hour | * | Every hour |
| Day of month | * | Every day |
| Month | * | Every month |
| Day of week | * | Every day of the week |

### Verification

The scheduled task was verified using:

`crontab -l`

Cron execution was investigated using:

`sudo tail -n 20 /var/log/cron`

The cron log confirmed that the script was executed at five-minute intervals.

The monitoring log was examined using:

`tail -n 10 ~/scripts/apache-monitor.log`

The results confirmed that cron successfully executed the enhanced script and recorded HTTP 200 responses.

### Monitoring Limitation

Because the script runs every five minutes, a brief service failure may occur between checks without being detected.

This limitation was demonstrated when systemd recovered Apache in approximately five seconds.

Periodic monitoring provides snapshots of service health, rather than a continuous record of every event.


## 4. Automated Apache Recovery with systemd

### Purpose

Systemd was configured to automatically restart Apache following an unexpected service failure.

This provides faster recovery than relying solely on the five-minute cron monitoring interval.

### Initial Investigation

The existing Apache restart policy was examined using:

`systemctl show httpd -p Restart -p StartLimitBurst -p StartLimitIntervalUSec`

The initial configuration reported:

- Restart=no
- StartLimitBurst=5
- StartLimitIntervalUSec=10s

This confirmed that Apache did not have an automatic restart policy enabled.

### Creating a systemd Override

Rather than modifying the original Apache service file, a systemd drop-in override was created.

The override was edited using:

`sudo env SYSTEMD_EDITOR=nano systemctl edit httpd`

The configuration was saved at:

`/etc/systemd/system/httpd.service.d/override.conf`

The following settings were added:

```ini
[Service]
Restart=on-failure
RestartSec=5s
```

### Configuration Explanation

| Setting | Purpose |
|---------|---------|
| Restart=on-failure | Restart Apache following certain unexpected failures |
| RestartSec=5s | Wait five seconds before attempting recovery |

Using a drop-in override preserves the original vendor-supplied service definition.

### Verifying the Override

The configuration was checked using:

`systemctl show httpd -p Restart -p RestartUSec -p DropInPaths`

The results confirmed:

- Restart=on-failure
- RestartUSec=5s
- DropInPaths pointing to the override file

### Controlled Failure Test

An unexpected Apache process failure was simulated in the isolated training environment using:

`sudo systemctl kill --kill-whom=main --signal=SIGKILL httpd`

The systemd journal was examined using:

`sudo journalctl -u httpd --since "10 minutes ago" --no-pager`

The journal recorded:

1. Apache processes being terminated.
2. The service failing with result 'signal'.
3. Systemd scheduling an automatic restart.
4. Apache starting successfully and listening on port 80.

The observed recovery delay was approximately five seconds.

### Intentional Stop Versus Unexpected Failure

An intentional administrative stop was tested using:

`sudo systemctl stop httpd`

Systemd did not automatically restart Apache following this command.

This distinction is important because administrators may deliberately stop services for maintenance, upgrades or troubleshooting.

The service was subsequently restored using:

`sudo systemctl start httpd`

### Recovery Limitations

Automatic restart is not a complete replacement for monitoring.

A service may be running while failing to respond correctly to HTTP requests.

The existing systemd start-rate limits also do not impose a permanent maximum number of restart attempts.

Further improvements could include monitoring restart frequency, generating alerts and investigating repeated service failures.


## 5. Testing and Results

### Testing Strategy

Both positive and negative tests were performed to verify that the monitoring script behaved correctly under different conditions.

A separate test script was created:

`/home/vagrant/scripts/apache-check-test.sh`

The test script used a separate log file:

`/home/vagrant/scripts/apache-monitor-test.log`

This allowed failure scenarios to be tested without modifying the live script executed by cron.

### Test Results

| Test | Expected Result | Actual Result |
|------|-----------------|---------------|
| Apache running, HTTP 200 | SUCCESS, exit 0 | Passed |
| Apache running, HTTP 404 | HTTP warning, exit 1 | Passed |
| Apache service stopped | Service warning, exit 1 | Passed |
| Bash syntax validation | No syntax errors | Passed |
| Cron scheduled execution | Every five minutes | Passed |
| Systemd recovery after SIGKILL | Automatic restart | Passed |

### HTTP Failure Simulation

A nonexistent web page was requested using curl:

`curl -s -o /dev/null -w "%{http_code}\n" http://localhost/this-page-does-not-exist.html`

Apache returned HTTP 404.

The test script correctly reported:

`WARNING: Apache running but HTTP status is 404`

The script returned exit status 1.

### Service Failure Simulation

Apache was deliberately stopped using:

`sudo systemctl stop httpd`

The test script correctly reported:

`WARNING: Apache service is not running`

The service was subsequently restarted.

### Log Verification

The monitoring results were examined using:

`tail -n 10 ~/scripts/apache-monitor.log`

Cron execution was verified using:

`sudo tail -n 20 /var/log/cron`

Systemd recovery events were investigated using:

`sudo journalctl -u httpd --since "10 minutes ago" --no-pager`

These logs provided evidence that the monitoring, scheduling and recovery mechanisms were functioning as intended.

## 6. Lessons Learned

This project provided practical experience in several important areas of Linux system administration.

### Bash Scripting

Developed a monitoring script using variables, command substitution, conditional statements, logical operators and exit codes.

### Service Management

Used systemctl to inspect, start, stop and monitor Apache.

Learned how systemd service definitions and drop-in overrides control service behaviour.

### Automation

Configured cron to execute a monitoring script automatically every five minutes.

Verified scheduled execution using system logs rather than relying solely on the crontab configuration.

### Troubleshooting

Investigated Bash syntax errors, including unmatched quotation marks.

Used bash -n to validate scripts before execution.

Examined systemd journal entries to understand service failures and automatic recovery.

### Testing

Performed positive and negative tests to verify the monitoring script's behaviour.

Learned the importance of keeping test scripts and test logs separate from live monitoring systems.

### Future Improvements

Potential enhancements include:

- Checking curl's exit status as well as its HTTP response code.
- Monitoring Apache from admin01 over the network.
- Generating alerts when failures are detected.
- Implementing log rotation for monitoring files.
- Monitoring additional services such as SSH.
- Exploring systemd timers as an alternative to cron.

## Conclusion

The project successfully demonstrated automated Apache monitoring and service recovery using Bash, cron and systemd.

It provided practical experience in service management, scripting, automation, logging, testing and troubleshooting within a Rocky Linux training environment.

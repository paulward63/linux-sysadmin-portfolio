
# Bash Scripting and Automation

This section documents Bash scripting exercises completed as part of my Linux system administration training.

## Project 1 — Apache Service Health Monitor

**Script:** `apache-check.sh`

**Environment:** Rocky Linux 9, Apache HTTP Server, Vagrant and VirtualBox.

### Purpose

Monitor the Apache HTTP Server (`httpd`) and report whether the service is running.

### Features

- Checks Apache using `systemctl`.
- Records the date and time of each check.
- Displays a SUCCESS or WARNING message.
- Appends results to `apache-monitor.log`.
- Returns exit code 0 when Apache is running.
- Returns exit code 1 when Apache is stopped.

### Running the script

```bash
chmod +x apache-check.sh
./apache-check.sh
```

The script writes its log to `$HOME/scripts/apache-monitor.log`, so that directory must exist and be writable.

### Testing

The script was tested on a Rocky Linux 9 virtual machine with Apache running and stopped.

Both conditions were successfully detected.

### Skills demonstrated

- Bash scripting and conditional statements
- Variables and command substitution
- Linux service management with systemd
- Exit codes
- Output redirection and pipes
- Logging with `tee`
- File permissions
- Troubleshooting and testing

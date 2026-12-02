
#!/bin/bash

# Apache HTTP Server health check
# Linux System Administration Training

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
LOGFILE="$HOME/scripts/apache-monitor.log"

if systemctl is-active --quiet httpd; then
    echo "$TIMESTAMP - SUCCESS: Apache is running" | tee -a "$LOGFILE"
    exit 0
else
    echo "$TIMESTAMP - WARNING: Apache is not running" | tee -a "$LOGFILE"
    exit 1
fi

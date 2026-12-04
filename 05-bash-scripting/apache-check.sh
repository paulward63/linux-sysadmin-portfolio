
#!/bin/bash

# Apache HTTP Server health check
# Linux System Administration Training

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
LOGFILE="$HOME/scripts/apache-monitor.log"

HTTP_STATUS=$(curl -s --max-time 5 -o /dev/null -w "%{http_code}" http://localhost)

if systemctl is-active --quiet httpd && [ "$HTTP_STATUS" = "200" ]; then

    echo "$TIMESTAMP - SUCCESS: Apache running, HTTP $HTTP_STATUS" | tee -a "$LOGFILE"
   exit 0

elif ! systemctl is-active --quiet httpd; then

    echo "$TIMESTAMP - WARNING: Apache service is not running" | tee -a "$LOGFILE"
    exit 1

else
    echo "$TIMESTAMP - WARNING: Apache running but HTTP status is $HTTP_STATUS" | tee -a "$LOGFILE"
    exit 1
fi

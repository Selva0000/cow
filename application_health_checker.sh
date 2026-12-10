#!/bin/bash

set -u

URL="https://52.66.14.53"
LOG_FILE="application_health.log"

touch "$LOG_FILE"

echo "======================================"
echo "     APPLICATION HEALTH CHECKER"
echo "======================================"
echo "Date: $(date)"
echo "Application URL: $URL"
echo

HTTP_STATUS=$(curl -k -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
    echo "[$(date)] SUCCESS: Application is UP. HTTP $HTTP_STATUS" | tee -a "$LOG_FILE"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
    echo "[$(date)] ALERT: Application is DOWN. HTTP $HTTP_STATUS" | tee -a "$LOG_FILE"
fi

echo
echo "======================================"
echo "       HEALTH CHECK COMPLETED"
echo "======================================"

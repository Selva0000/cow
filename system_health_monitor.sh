#!/bin/bash

set -u

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

LOG_FILE="system_health.log"
touch "$LOG_FILE"
echo "       SYSTEM HEALTH MONITOR"
echo "Date: $(date)"
echo

log_alert() {
    echo "[$(date)] ALERT: $1" | tee -a "$LOG_FILE"
}

CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}' | cut -d. -f1)

echo "CPU Usage: ${CPU_USAGE}%"

if (( CPU_USAGE > CPU_THRESHOLD )); then
    log_alert "High CPU usage: ${CPU_USAGE}%"
fi

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if (( MEMORY_USAGE > MEMORY_THRESHOLD )); then
    log_alert "High memory usage: ${MEMORY_USAGE}%"
fi

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if (( DISK_USAGE > DISK_THRESHOLD )); then
    log_alert "High disk usage: ${DISK_USAGE}%"
fi

PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"

echo
echo "Top 5 CPU-consuming processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo "COMPLETED"

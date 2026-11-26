
#!/bin/bash

set -Eeuo pipefail

# Locate the project directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Load configuration
source "$PROJECT_ROOT/config/monitor.conf"

# Create log directory if it does not exist
mkdir -p "$PROJECT_ROOT/$LOG_DIR"

LOG_FILE="$PROJECT_ROOT/$LOG_DIR/health-$(date +%F).log"

# Collect CPU usage
read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
CPU_IDLE_BEFORE=$((idle + iowait))
CPU_TOTAL_BEFORE=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
CPU_IDLE_AFTER=$((idle + iowait))
CPU_TOTAL_AFTER=$((user + nice + system + idle + iowait + irq + softirq + steal))

CPU_TOTAL_DIFF=$((CPU_TOTAL_AFTER - CPU_TOTAL_BEFORE))
CPU_IDLE_DIFF=$((CPU_IDLE_AFTER - CPU_IDLE_BEFORE))

if (( CPU_TOTAL_DIFF > 0 )); then
    CPU_USAGE=$(( (100 * (CPU_TOTAL_DIFF - CPU_IDLE_DIFF)) / CPU_TOTAL_DIFF ))
else
    CPU_USAGE=0
fi

# Collect memory usage
MEMORY_USAGE=$(awk '
/MemTotal:/ {total=$2}
/MemAvailable:/ {available=$2}
END {
    if (total > 0) {
        printf "%.0f", ((total - available) / total) * 100
    } else {
        print 0
    }
}' /proc/meminfo)

# Collect root disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Collect uptime and load average
SYSTEM_UPTIME=$(uptime -p)
LOAD_AVERAGE=$(awk '{print $1 " " $2 " " $3}' /proc/loadavg)

# Determine overall health
STATUS="HEALTHY"
WARNINGS=()

if (( CPU_USAGE >= CPU_WARNING_THRESHOLD )); then
    STATUS="WARNING"
    WARNINGS+=("High CPU usage")
fi

if (( MEMORY_USAGE >= MEMORY_WARNING_THRESHOLD )); then
    STATUS="WARNING"
    WARNINGS+=("High memory usage")
fi

if (( DISK_USAGE >= DISK_WARNING_THRESHOLD )); then
    STATUS="WARNING"
    WARNINGS+=("High disk usage")
fi

# Display monitoring report
{
    echo "=========================================="
    echo "       LINUX SERVER HEALTH REPORT"
    echo "=========================================="
    echo "Timestamp       : $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Hostname        : $(hostname)"
    echo "CPU Usage       : ${CPU_USAGE}%"
    echo "Memory Usage    : ${MEMORY_USAGE}%"
    echo "Disk Usage      : ${DISK_USAGE}%"
    echo "System Uptime   : ${SYSTEM_UPTIME}"
    echo "Load Average    : ${LOAD_AVERAGE}"
    echo "Overall Status  : ${STATUS}"

    if (( ${#WARNINGS[@]} > 0 )); then
        echo "Warnings        :"
        for warning in "${WARNINGS[@]}"; do
            echo "  - $warning"
        done
    else
        echo "Warnings        : None"
    fi

    echo "=========================================="
    echo
} | tee -a "$LOG_FILE"


#!/bin/bash

set -Eeuo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="$PROJECT_ROOT/src/health_check.sh"
LOG_FILE="$PROJECT_ROOT/logs/health-$(date +%F).log"

PASS=0
FAIL=0

check() {
    local description="$1"
    local result="$2"

    if [[ "$result" == "true" ]]; then
        echo "[PASS] $description"
        ((PASS+=1))
    else
        echo "[FAIL] $description"
        ((FAIL+=1))
    fi
}

echo "======================================"
echo " LINUX SERVER HEALTH MONITOR - TESTS"
echo "======================================"

# Test 1: Monitoring script exists
check "Monitoring script exists" "$([[ -f "$SCRIPT" ]] && echo true || echo false)"

# Test 2: Monitoring script is executable
check "Monitoring script is executable" "$([[ -x "$SCRIPT" ]] && echo true || echo false)"

# Test 3: Run monitoring script
OUTPUT=$("$SCRIPT")

check "Monitoring script executes successfully" "$([[ -n "$OUTPUT" ]] && echo true || echo false)"

# Test 4: CPU information appears
check "CPU usage is reported" "$(grep -q 'CPU Usage' <<< "$OUTPUT" && echo true || echo false)"

# Test 5: Memory information appears
check "Memory usage is reported" "$(grep -q 'Memory Usage' <<< "$OUTPUT" && echo true || echo false)"

# Test 6: Disk information appears
check "Disk usage is reported" "$(grep -q 'Disk Usage' <<< "$OUTPUT" && echo true || echo false)"

# Test 7: Overall health status appears
check "Overall health status is reported" "$(grep -q 'Overall Status' <<< "$OUTPUT" && echo true || echo false)"

# Test 8: Log file is created
check "Monitoring log file exists" "$([[ -f "$LOG_FILE" ]] && echo true || echo false)"

echo "======================================"
echo "Tests passed: $PASS"
echo "Tests failed: $FAIL"
echo "======================================"

if (( FAIL > 0 )); then
    exit 1
fi

echo "All tests passed successfully!"

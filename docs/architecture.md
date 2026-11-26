
# Linux Server Health Monitor — Architecture

## 1. Project Overview

The Linux Server Health Monitor is a lightweight Bash-based monitoring
utility that collects essential Linux system health metrics.

It is designed to help administrators quickly inspect server resource
utilization and identify potential resource-related warnings.

## 2. Architecture

```text
             Linux Server
                  |
                  v
       Health Monitoring Script
          (health_check.sh)
                  |
          +-------+-------+
          |       |       |
          v       v       v
         CPU    Memory   Disk
          |       |       |
          +-------+-------+
                  |
                  v
          Threshold Evaluation
                  |
             +----+----+
             |         |
             v         v
          HEALTHY    WARNING
             |         |
             +----+----+
                  |
                  v
          Monitoring Report
                  |
                  v
             Log File
```

## 3. Components

| Component | Responsibility |
|---|---|
| health_check.sh | Collects and evaluates system metrics |
| monitor.conf | Stores configurable warning thresholds |
| test_health_check.sh | Runs automated validation checks |
| logs/ | Stores generated monitoring reports |
| README.md | Provides project documentation |

## 4. Metrics Collected

- CPU utilization percentage
- Memory utilization percentage
- Root filesystem disk utilization
- System uptime
- System load average

## 5. Alert Evaluation

The script compares CPU, memory, and disk utilization against
configurable warning thresholds.

Default thresholds:

- CPU: 80%
- Memory: 80%
- Disk: 80%

If any metric reaches or exceeds its threshold, the overall
status changes to WARNING.

Otherwise, the status is HEALTHY.

## 6. Execution Flow

1. Load monitoring configuration.
2. Collect CPU utilization.
3. Collect memory utilization.
4. Collect root filesystem utilization.
5. Collect uptime and load average.
6. Evaluate configured thresholds.
7. Display the monitoring report.
8. Append the report to the daily log file.

## 7. Technology Stack

- Linux
- Bash Shell Scripting
- Ubuntu / WSL2
- Git
- GitHub

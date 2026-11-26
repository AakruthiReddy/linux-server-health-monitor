
# Linux Server Health Monitor

A lightweight Linux server monitoring utility built using Bash scripting.
It collects CPU, memory, disk, uptime, and load-average metrics,
evaluates configurable resource thresholds, and generates daily
monitoring reports.

## Project Overview

This project automates basic Linux server health checks through a
Bash script. It helps administrators inspect resource utilization
and identify potential system resource warnings.

The project includes configurable thresholds, automated tests,
and daily log generation.

## Features

- CPU utilization monitoring
- Memory utilization monitoring
- Disk utilization monitoring
- System uptime reporting
- Load average reporting
- Configurable warning thresholds
- HEALTHY and WARNING status evaluation
- Timestamped daily log files
- Automated shell-based validation tests

## Technology Stack

| Technology | Purpose |
|---|---|
| Linux | Operating environment |
| Bash | Monitoring automation |
| Ubuntu | Development and testing environment |
| Git | Version control |
| GitHub | Source code hosting |

## Repository Structure

```text
linux-server-health-monitor/
├── config/
│   └── monitor.conf
├── docs/
│   └── architecture.md
├── logs/
│   └── .gitkeep
├── src/
│   └── health_check.sh
├── tests/
│   └── test_health_check.sh
├── .gitignore
└── README.md
```

## Prerequisites

- Linux system or WSL2 with Ubuntu
- Bash shell
- Standard Linux utilities: awk, df, date, uptime, hostname
- Git (for version control)

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR-GITHUB-USERNAME/linux-server-health-monitor.git
```

Navigate into the project:

```bash
cd linux-server-health-monitor
```

Make the monitoring and test scripts executable:

```bash
chmod +x src/health_check.sh
chmod +x tests/test_health_check.sh
```

## Configuration

Edit the configuration file:

```bash
nano config/monitor.conf
```

Default warning thresholds:

```bash
CPU_WARNING_THRESHOLD=80
MEMORY_WARNING_THRESHOLD=80
DISK_WARNING_THRESHOLD=80
LOG_DIR="logs"
```

Change these values to adjust the warning thresholds.

## Running the Monitor

Execute:

```bash
./src/health_check.sh
```

The script displays a report containing:

- CPU usage
- Memory usage
- Disk usage
- System uptime
- Load average
- Overall health status

## Log Management

Reports are stored in the logs directory.

Example:

```text
logs/health-YYYY-MM-DD.log
```

View the current day's report:

```bash
cat logs/health-$(date +%F).log
```

Generated log files are excluded from Git using `.gitignore`.

## Running Automated Tests

Execute:

```bash
./tests/test_health_check.sh
```

The test script validates:

1. Monitoring script existence
2. Script executable permissions
3. Successful script execution
4. CPU metric reporting
5. Memory metric reporting
6. Disk metric reporting
7. Overall health status reporting
8. Log file creation

## Architecture

See [Architecture Documentation](docs/architecture.md).

## Project Purpose

This project demonstrates practical Linux administration and
DevOps automation through shell scripting, resource monitoring,
configuration management, logging, testing, and version control.

## Future Improvements

- Email or messaging alerts
- Continuous monitoring with scheduled execution
- Process-level resource monitoring
- Remote server monitoring
- Integration with Prometheus and Grafana
- Automated deployment through CI/CD

## Author

DevOps Portfolio Project

# 05. System Monitoring

Linux system monitoring scripts to check disk, memory, CPU, uptime and system resource usage.

## Scripts

| Script | Description |
|---|---|
| `disk_usage.sh` | Display disk space usage |
| `memory_usage.sh` | Display RAM and swap usage |
| `cpu_usage.sh` | Display CPU information and usage |
| `system_information.sh` | Display basic system information |
| `uptime_monitor.sh` | Display system uptime and logged-in users |
| `load_average.sh` | Display system load average |
| `resource_alert.sh` | Alert when disk or memory usage is high |

## Commands Covered

- `df -h` – Display disk usage
- `free -h` – Display memory usage
- `lscpu` – Display CPU information
- `top` – Monitor running processes and CPU usage
- `uptime` – Display uptime and load average
- `uname` – Display kernel information
- `hostname` – Display system hostname
- `nproc` – Display available processing units
- `awk` – Extract and process system information

## Requirements
- Ubuntu Linux
- Bash
- Standard Linux utilities

## Execution

```bash
chmod +x *.sh

./disk_usage.sh
./memory_usage.sh
./cpu_usage.sh
./system_information.sh
./uptime_monitor.sh
./load_average.sh
./resource_alert.sh
```

## Customization

In `resource_alert.sh`, change these values to adjust alert thresholds:

```bash
DISK_LIMIT=80
MEMORY_LIMIT=80
```

**Note:** Resource alerts are threshold-based terminal warnings, not automatic notifications.

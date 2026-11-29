# 11 - Process Management in Bash

This directory contains my Bash scripting practice focused on Linux process management and system monitoring.

Process management involves checking, monitoring and controlling running processes in Linux.

These concepts are important for Linux Administration and DevOps because applications, services and background tasks run as processes.

## Topics Covered

### 1. Process Checking
- Understanding Linux processes.
- Listing running processes using `ps`.
- Searching processes using `pgrep`.
- Filtering process information using `grep`.
- Understanding process IDs (PID).
- Checking current shell process information.

### 2. Background Processes
- Running commands in the background using `&`.
- Getting process IDs using `$!`.
- Listing background jobs using `jobs`.
- Checking process status using `kill -0`.
- Terminating processes using `kill`.
- Understanding the `wait` command.

### 3. Process Monitoring
- Checking system uptime using `uptime`.
- Checking CPU availability using `nproc`.
- Monitoring memory using `free`.
- Checking disk usage using `df`.
- Monitoring processes using `top`.
- Sorting processes by CPU usage using `ps`.

## Important Commands

| Command | Description |
|---|---|
| `ps aux` | Displays running processes. |
| `pgrep` | Searches processes by name. |
| `grep` | Filters matching text. |
| `jobs` | Displays background jobs. |
| `kill` | Sends signals to processes. |
| `wait` | Waits for background processes. |
| `uptime` | Displays system uptime. |
| `nproc` | Displays available CPU processing units. |
| `free -h` | Displays memory usage. |
| `df -h` | Displays disk usage. |
| `top` | Provides live process monitoring. |

## Files

| File | Description |
|---|---|
| `process_check.sh` | Checks and searches running processes. |
| `background_process.sh` | Demonstrates background process execution. |
| `process_monitoring.sh` | Displays system resource and process information. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./process_check.sh
./background_process.sh
./process_monitoring.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand Linux processes, background execution and system monitoring commands.

Apply these concepts to monitor applications, manage background tasks and troubleshoot Linux systems in DevOps environments.

---

**Learning Linux and DevOps one script at a time. 🚀**

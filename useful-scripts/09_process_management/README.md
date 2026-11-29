# 09. Process Management

Linux process management scripts for checking, monitoring and managing running processes.

## Scripts

| Script | Description |
|---|---|
| `process_check.sh` | Display running processes |
| `kill_process.sh` | Terminate a process using its PID |
| `process_monitor.sh` | Monitor processes continuously |
| `zombie_process_check.sh` | Identify zombie processes |
| `high_cpu_process.sh` | Display processes consuming the most CPU |

## Commands Covered

- `ps aux` – Display running processes
- `ps -ef` – Display process information
- `kill` – Send signals to processes
- `kill -0` – Check process existence and permission
- `top` – Monitor processes interactively
- `awk` – Filter process information
- `head` – Display the first lines
- `sleep` – Pause script execution

## Important Process Concepts

| Term | Meaning |
|---|---|
| PID | Process ID |
| PPID | Parent Process ID |
| Zombie | Process that has exited but whose exit status has not been collected by its parent |
| CPU Usage | Processor usage by a process |
| Memory Usage | RAM used by a process |
| Signal | Message sent to control a process |

## Requirements
- Ubuntu Linux
- Bash
- Standard Linux utilities

## Execution

```bash
chmod +x *.sh

./process_check.sh
./kill_process.sh
./process_monitor.sh
./zombie_process_check.sh
./high_cpu_process.sh
```

## Important Notes

- Always verify the PID before terminating a process.
- `kill` sends SIGTERM by default, allowing graceful termination.
- Avoid using `kill -9` unless necessary.
- A zombie process cannot be killed directly; its parent must collect its exit status.
- Use a practice environment when testing process termination.

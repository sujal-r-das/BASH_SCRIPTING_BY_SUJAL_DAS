# 11. Service Management

Linux service management scripts for controlling and monitoring system services using systemd.

## Scripts

| Script | Description |
|---|---|
| `start_service.sh` | Start a Linux service |
| `stop_service.sh` | Stop a running service |
| `restart_service.sh` | Restart a service |
| `service_status.sh` | Display service status |
| `enable_service.sh` | Enable a service at system startup |

## Commands Covered

- `systemctl start` – Start a service
- `systemctl stop` – Stop a service
- `systemctl restart` – Restart a service
- `systemctl status` – Check service status
- `systemctl enable` – Enable service at boot
- `systemctl disable` – Disable service at boot
- `systemctl is-active` – Check whether a service is running

## Requirements
- Ubuntu Linux
- Bash
- systemd
- Sudo privileges for service management

## Execution

```bash
chmod +x *.sh

sudo ./start_service.sh
sudo ./stop_service.sh
sudo ./restart_service.sh

./service_status.sh

sudo ./enable_service.sh
```

## Important Notes

- `start` runs a service immediately.
- `enable` configures a service to start automatically at boot.
- `stop` stops a running service.
- `restart` restarts a service.
- `status` displays the current service state.
- Use actual installed service names, such as `ssh`, `cron` or `nginx`.
- Avoid stopping critical system services.

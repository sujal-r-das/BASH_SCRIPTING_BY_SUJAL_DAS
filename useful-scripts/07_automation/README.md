# 07. Automation

Linux automation scripts for backups, log cleanup, service monitoring and database backup operations.

## Scripts

| Script | Description |
|---|---|
| `automated_backup.sh` | Create timestamped compressed backups |
| `log_cleanup.sh` | Remove old log files |
| `directory_backup.sh` | Create compressed directory backups |
| `service_monitor.sh` | Check Linux service status |
| `database_backup.sh` | Backup MySQL/MariaDB databases |
| `backup_rotation.sh` | Retain recent backups and remove older ones |

## Commands Covered

- `tar` – Create compressed backups
- `date` – Generate timestamps
- `find` – Locate old files
- `systemctl` – Manage and monitor services
- `mysqldump` – Export database backups
- `mkdir` – Create directories
- `sort` – Sort backup files
- `rm` – Remove old files

## Requirements
- Ubuntu Linux
- Bash
- Standard Linux utilities
- MySQL/MariaDB client for database backups
- Sudo privileges for protected directories and services

## Execution

```bash
chmod +x *.sh

./automated_backup.sh
./log_cleanup.sh
./directory_backup.sh
./service_monitor.sh
./database_backup.sh
./backup_rotation.sh
```

## Important Notes

- Verify backup files before deleting original data.
- Test cleanup and rotation scripts using sample directories.
- Database backup requires valid database credentials and permissions.
- Avoid storing database passwords directly inside scripts.
- Test automation scripts before scheduling them in production.

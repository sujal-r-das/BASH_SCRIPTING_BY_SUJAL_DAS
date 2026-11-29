# 12. Scheduling

Linux task scheduling scripts for automating repetitive tasks using Cron and Crontab.

## Scripts

| Script | Description |
|---|---|
| `cron_setup.sh` | Add a scheduled task to crontab |
| `cron_list.sh` | Display current user's cron jobs |
| `scheduled_task_check.sh` | Check cron service and scheduled tasks |

## Commands Covered

- `crontab -e` – Edit scheduled tasks
- `crontab -l` – List scheduled tasks
- `crontab -r` – Remove all scheduled tasks
- `systemctl status cron` – Check cron service
- `systemctl start cron` – Start cron service
- `systemctl enable cron` – Enable cron at startup

## Cron Syntax

```text
* * * * * command
| | | | |
| | | | └── Day of week (0-7)
| | | └──── Month (1-12)
| | └────── Day of month (1-31)
| └──────── Hour (0-23)
└────────── Minute (0-59)
```

## Examples

| Schedule | Meaning |
|---|---|
| `* * * * *` | Every minute |
| `*/5 * * * *` | Every 5 minutes |
| `0 * * * *` | Every hour |
| `0 9 * * *` | Every day at 9 AM |
| `0 0 * * 0` | Every Sunday at midnight |

## Requirements
- Ubuntu Linux
- Bash
- Cron service

## Execution

```bash
chmod +x *.sh

./cron_setup.sh
./cron_list.sh
./scheduled_task_check.sh
```

## Important Notes

- Cron runs scheduled commands automatically.
- Use absolute paths for scripts and commands.
- Use `crontab -l` to verify scheduled jobs.
- Cron jobs run with a limited environment.
- Use logs to troubleshoot scheduled tasks.
- Test scheduled scripts before using them in production.

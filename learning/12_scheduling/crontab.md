# Crontab – Linux Scheduling

## What is Crontab?
- Crontab is used to schedule tasks automatically in Linux.
- It runs commands or scripts at specified times.
- The cron service manages scheduled tasks.

## Crontab Syntax

```bash
* * * * * command
| | | | |
| | | | └── Day of week (0-7)
| | | └──── Month (1-12)
| | └────── Day of month (1-31)
| └──────── Hour (0-23)
└────────── Minute (0-59)
```

## Common Examples

| Schedule | Command |
|---|---|
| Every minute | `* * * * *` |
| Every 5 minutes | `*/5 * * * *` |
| Every hour | `0 * * * *` |
| Every day at 9 AM | `0 9 * * *` |
| Every Sunday at 10 AM | `0 10 * * 0` |
| Every month | `0 0 1 * *` |
| Every day at midnight | `0 0 * * *` |

## Crontab Commands

```bash
crontab -e       # Edit scheduled tasks
crontab -l       # List scheduled tasks
crontab -r       # Remove all scheduled tasks
crontab -u user -l  # List another user's tasks (with permission)
```

## Scheduling Shell Scripts

Run a script every day at 8 AM:

```bash
0 8 * * * /home/sujal/scripts/backup.sh
```

Run a script every 5 minutes:

```bash
*/5 * * * * /home/sujal/scripts/monitor.sh
```

Save output in a log file:

```bash
0 9 * * * /home/sujal/scripts/backup.sh >> /home/sujal/backup.log 2>&1
```

## Special Scheduling Strings

| String | Meaning |
|---|---|
| `@reboot` | Run at system startup |
| `@hourly` | Run every hour |
| `@daily` | Run once a day |
| `@weekly` | Run once a week |
| `@monthly` | Run once a month |
| `@yearly` | Run once a year |

Example:

```bash
@reboot /home/sujal/scripts/startup.sh
```

## Important Notes
- Use the absolute path of scripts and commands.
- Give scripts execute permission using `chmod +x`.
- Cron runs with a limited environment, so define required paths when needed.
- Check logs to troubleshoot scheduled tasks.
- Use `crontab -l` to verify scheduled jobs.

# Useful Linux & DevOps Scripts

A collection of practical Bash scripts for Linux system administration, automation, monitoring, networking and DevOps operations.

This repository contains scripts designed for hands-on practice using **Ubuntu Linux**.

## Project Structure

| No. | Directory | Description |
|---|---|---|
| 01 | `01_user_management` | Create, delete and manage Linux users |
| 02 | `02_group_management` | Create and manage Linux groups |
| 03 | `03_file_management` | File creation, backup, search and cleanup |
| 04 | `04_permissions` | Manage file permissions and ownership |
| 05 | `05_system_monitoring` | Monitor CPU, memory, disk and system resources |
| 06 | `06_networking` | Check connectivity, ports, DNS and network interfaces |
| 07 | `07_automation` | Automate backups, log cleanup and service monitoring |
| 08 | `08_devops` | Docker, Git, deployment and application monitoring |
| 09 | `09_process_management` | Check and manage Linux processes |
| 10 | `10_package_management` | Install, remove and update Ubuntu packages |
| 11 | `11_service_management` | Start, stop and manage Linux services |
| 12 | `12_scheduling` | Automate tasks using Cron and Crontab |

## Technologies & Commands

- **Bash Scripting** – Automation and task execution
- **Linux** – System administration
- **APT** – Package management
- **systemctl** – Service management
- **Docker** – Container management
- **Git** – Version control
- **Cron** – Task scheduling
- **Networking** – Connectivity and DNS troubleshooting

## Requirements

- Ubuntu Linux
- Bash shell
- Basic Linux command-line knowledge
- Sudo privileges for administrative scripts
- Additional tools such as Docker, Git and curl for relevant scripts

## How to Use

Clone the repository:

```bash
git clone <your-github-repository-url>
```

Navigate to the scripts directory:

```bash
cd bash-scripting-for-git/useful-scripts
```

Navigate to any category:

```bash
cd 01_user_management
```

Give execution permission:

```bash
chmod +x *.sh
```

Run a script:

```bash
./user_list.sh
```

For administrative operations:

```bash
sudo ./create_user.sh
```

## Important Notes

- Review scripts before executing them.
- Use a virtual machine or test environment for practice.
- Some scripts require root privileges.
- Be careful with scripts that delete files, users, groups or Docker resources.
- Never store passwords or sensitive credentials directly in scripts.

## Learning Objective

Build practical Linux administration and DevOps skills through reusable Bash scripts and real-world automation examples.

---

**Author:** Sujal Das

**Platform:** Ubuntu Linux

**Language:** Bash

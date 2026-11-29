# 08. DevOps Scripts

Practical Bash scripts for common DevOps operations, including Docker, Git, deployments, application monitoring and Linux services.

## Scripts

| Script | Description |
|---|---|
| `docker_status.sh` | Display Docker containers and images |
| `service_restart.sh` | Restart a Linux service |
| `deployment_check.sh` | Check deployment directory files |
| `log_monitoring.sh` | Monitor application logs in real time |
| `docker_cleanup.sh` | Remove unused Docker resources |
| `container_health_check.sh` | Check Docker container status and health |
| `git_status_check.sh` | Display Git repository status |
| `application_health_check.sh` | Check application HTTP availability |

## Commands Covered

- `docker ps` – List containers
- `docker images` – List Docker images
- `docker system prune` – Remove unused Docker resources
- `docker inspect` – Inspect container information
- `systemctl` – Manage Linux services
- `tail -f` – Monitor logs
- `git status` – Check repository changes
- `git log` – Display commit history
- `curl` – Test application availability

## Requirements
- Ubuntu Linux
- Bash
- Docker for Docker scripts
- Git for Git scripts
- curl for application health checks
- Sudo privileges for service operations

Install curl if required:

```bash
sudo apt update
sudo apt install curl
```

## Execution

```bash
chmod +x *.sh

./docker_status.sh
sudo ./service_restart.sh
./deployment_check.sh
./log_monitoring.sh
./docker_cleanup.sh
./container_health_check.sh
./git_status_check.sh
./application_health_check.sh
```

## Important Notes

- Docker scripts require Docker to be installed and accessible.
- `docker system prune` removes unused Docker resources.
- Container health information is available only when a Docker health check is configured.
- Application health checks use HTTP status codes.
- Test scripts in a development environment before production use.

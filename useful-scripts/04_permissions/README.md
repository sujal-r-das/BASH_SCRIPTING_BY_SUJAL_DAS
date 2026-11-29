# 04. Permissions Management

Linux permission and ownership management scripts for files and directories.

## Scripts

| Script | Description |
|---|---|
| `change_permissions.sh` | Change file or directory permissions |
| `change_ownership.sh` | Change owner and group |
| `permission_check.sh` | Display permissions and ownership |
| `bulk_permission_change.sh` | Change permissions of multiple files |
| `directory_access_check.sh` | Check read, write and execute access |

## Commands Covered

- `chmod` – Change permissions
- `chown` – Change ownership
- `ls -l` – Display permissions
- `stat` – Display file information
- `find` – Locate files
- `-r`, `-w`, `-x` – Check access permissions

## Permission Examples

| Permission | Meaning |
|---|---|
| `755` | Owner: Full, Group: Read/Execute, Others: Read/Execute |
| `644` | Owner: Read/Write, Group/Others: Read |
| `700` | Owner: Full access |
| `777` | Everyone: Full access |

## Requirements
- Ubuntu Linux
- Bash
- Sudo privileges for ownership changes

## Execution

```bash
chmod +x *.sh

./change_permissions.sh
sudo ./change_ownership.sh
./permission_check.sh
```

**Note:** Test permission changes in a practice directory. Avoid using `777` on important system files or directories.

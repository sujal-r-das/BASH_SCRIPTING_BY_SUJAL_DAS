# 03. File Management

Linux file and directory management scripts for creating, searching, backing up and cleaning files.

## Scripts

| Script | Description |
|---|---|
| `create_file.sh` | Create a new file |
| `create_directory.sh` | Create a new directory |
| `file_backup.sh` | Create a file backup |
| `directory_cleanup.sh` | Remove an empty directory |
| `file_search.sh` | Search files by name or pattern |
| `empty_file_cleanup.sh` | Find and remove empty files |
| `duplicate_file_check.sh` | Find files with identical content |

## Commands Covered

- `touch` – Create files
- `mkdir` – Create directories
- `cp` – Copy files
- `rmdir` – Remove empty directories
- `find` – Search files and directories
- `sha256sum` – Generate file checksums
- `sort` and `awk` – Process command output

## Requirements
- Ubuntu Linux
- Bash
- Standard Linux utilities

## Execution

```bash
chmod +x *.sh
./create_file.sh
./create_directory.sh
./file_backup.sh
```

**Note:** Test cleanup scripts in a practice directory before using them on important data. Always review files before confirming deletion.

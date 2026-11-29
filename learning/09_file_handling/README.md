# 09 - File Handling in Bash

This directory contains my Bash scripting practice focused on creating, reading, writing and processing files using Bash.

File handling is an important part of Linux administration and DevOps automation because many tasks involve managing configuration files, logs, backups and directories.

## Topics Covered

### 1. Creating Files
- Creating empty files using `touch`.
- Creating directories using `mkdir`.
- Creating files inside directories.
- Listing files and directories using `ls`.

### 2. Reading Files
- Reading file contents using `cat`.
- Checking file existence using `-f`.
- Reading files line by line using `while`.
- Using `read` to process individual lines.

### 3. Writing Files
- Writing content using `>`.
- Appending content using `>>`.
- Displaying file contents using `cat`.
- Adding system information to files.

### 4. File Iteration
- Iterating through files using `for` loops.
- Working with file patterns such as `*.txt`.
- Checking whether matching paths are regular files.
- Counting files using loops.

## Important Commands and Syntax

| Command / Syntax | Description |
|---|---|
| `touch` | Creates an empty file. |
| `mkdir` | Creates a directory. |
| `mkdir -p` | Creates directories including missing parent directories. |
| `cat` | Displays file contents. |
| `>` | Creates or overwrites file content. |
| `>>` | Appends content to a file. |
| `ls -l` | Lists files with detailed information. |
| `-f` | Checks whether a regular file exists. |
| `*.txt` | Matches filenames ending in `.txt`. |
| `read -r` | Reads a line without interpreting backslashes. |

## Files

| File | Description |
|---|---|
| `create_file.sh` | Creates files and directories. |
| `read_file.sh` | Reads file contents and processes lines. |
| `write_file.sh` | Writes and appends data to files. |
| `file_iteration.sh` | Iterates through files and counts them. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./create_file.sh
./read_file.sh
./write_file.sh
./file_iteration.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand file handling in Bash and use these operations to manage files, directories, logs and configuration data.

These concepts are useful for Linux administration, backup management and DevOps automation.

---

**Learning Linux and DevOps one script at a time. 🚀**

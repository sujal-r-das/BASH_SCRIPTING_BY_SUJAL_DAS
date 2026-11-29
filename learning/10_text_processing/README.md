# 10 - Text Processing in Bash

This directory contains my Bash scripting practice focused on text processing utilities in Linux.

Text processing commands are used to search, extract, filter and modify information from files, logs and command outputs.

These utilities are commonly used in Linux Administration and DevOps workflows.

## Topics Covered

### 1. GREP
- Searching for specific words or patterns.
- Case-insensitive searching.
- Displaying matching line numbers.
- Counting matching lines.
- Searching multiple patterns.
- Recursive searching.

### 2. SED
- Understanding the Stream Editor.
- Searching and replacing text.
- Replacing first and all occurrences.
- Deleting specific lines.
- Modifying files directly using `-i`.

### 3. AWK
- Processing structured text.
- Extracting columns and fields.
- Using `$0`, `$1`, `$2` and `$3`.
- Filtering records using conditions.
- Understanding `NR` and `NF`.
- Using `BEGIN` and `END`.

### 4. CUT
- Extracting specific fields.
- Working with delimiters.
- Selecting multiple columns.
- Extracting characters by position.

## Important Commands and Options

| Command | Description |
|---|---|
| `grep` | Searches for matching text. |
| `grep -i` | Performs case-insensitive searching. |
| `grep -n` | Displays matching line numbers. |
| `sed` | Searches and modifies text. |
| `sed 's/old/new/g'` | Replaces all matching occurrences per line. |
| `awk` | Processes text using fields and patterns. |
| `awk '{print $1}'` | Prints the first field. |
| `cut -d` | Specifies a delimiter. |
| `cut -f` | Extracts selected fields. |
| `cut -c` | Extracts selected characters. |

## Files

| File | Description |
|---|---|
| `grep.sh` | Searching and filtering text using grep. |
| `sed.sh` | Searching, replacing and modifying text using sed. |
| `awk.sh` | Extracting and processing structured text using awk. |
| `cut.sh` | Extracting fields and characters using cut. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./grep.sh
./sed.sh
./awk.sh
./cut.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand Linux text processing utilities and use them to search logs, extract information, filter records and modify text files.

These commands are useful for log analysis, configuration management, server monitoring and DevOps automation.

---

**Learning Linux and DevOps one script at a time. 🚀**

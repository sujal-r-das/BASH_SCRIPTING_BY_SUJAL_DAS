# 03 - Operators in Bash

This directory contains my Bash scripting practice focused on arithmetic, comparison, logical, string and file test operators.

Operators are used to perform calculations, compare values, evaluate conditions and check files and directories.

## Topics Covered

### 1. Arithmetic Operators
- Addition (`+`)
- Subtraction (`-`)
- Multiplication (`*`)
- Division (`/`)
- Modulus (`%`)
- Exponentiation (`**`)
- Arithmetic expansion using `$(( ))`.

### 2. Comparison Operators
- `-eq` – Equal to.
- `-ne` – Not equal to.
- `-gt` – Greater than.
- `-lt` – Less than.
- `-ge` – Greater than or equal to.
- `-le` – Less than or equal to.

### 3. Logical Operators
- `&&` – Logical AND.
- `||` – Logical OR.
- `!` – Logical NOT.

### 4. String Operators
- `=` – String equality.
- `!=` – String inequality.
- `-z` – Checks for an empty string.
- `-n` – Checks for a non-empty string.

### 5. File Test Operators
- `-e` – Checks whether a path exists.
- `-f` – Checks whether a regular file exists.
- `-d` – Checks whether a directory exists.
- `-r` – Checks read permission.
- `-w` – Checks write permission.
- `-x` – Checks execute permission.
- `-s` – Checks whether a file is non-empty.

## Files

| File | Description |
|---|---|
| `arithmetic_operators.sh` | Performs arithmetic calculations. |
| `comparison_operators.sh` | Compares numerical values. |
| `logical_operators.sh` | Combines multiple conditions. |
| `string_operators.sh` | Compares and checks strings. |
| `file_test_operators.sh` | Checks files, directories and permissions. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./arithmetic_operators.sh
./comparison_operators.sh
./logical_operators.sh
./string_operators.sh
./file_test_operators.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand how operators work in Bash and apply them when performing calculations, evaluating conditions and managing Linux files and directories.

---

**Learning Linux and DevOps one script at a time. 🚀**

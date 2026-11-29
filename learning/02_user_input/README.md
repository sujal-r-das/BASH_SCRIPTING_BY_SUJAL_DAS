# 02 - User Input & Positional Parameters

This directory contains my Bash scripting practice focused on user input, positional parameters, special variables and command-line arguments.

## Topics Covered

### 1. User Input
- Taking input using `read`.
- Using `read -p` for displaying prompts.
- Storing input in variables.
- Displaying user information.

### 2. Positional Parameters
- `$0` – Script name.
- `$1` – First argument.
- `$2` – Second argument.
- `$3` – Third argument.
- `${10}` – Tenth argument.

### 3. Special Variables
- `$#` – Total number of arguments.
- `$@` – All arguments individually.
- `$*` – All arguments together.
- `$$` – Current shell process ID.
- `$?` – Previous command exit status.
- `$!` – Last background process ID.

### 4. Command-Line Arguments
- Passing arguments during script execution.
- Accessing arguments using positional parameters.
- Validating the number of arguments.
- Handling missing or incorrect arguments.
- Using `exit` to terminate scripts.

## Files

| File | Description |
|---|---|
| `user_input.sh` | Accepting input using the read command. |
| `positional_parameters.sh` | Working with positional parameters. |
| `special_variables.sh` | Understanding Bash special variables. |
| `command_line_arguments.sh` | Handling and validating arguments. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run scripts:

```bash
./user_input.sh
```

```bash
./positional_parameters.sh Sujal Ubuntu DevOps
```

```bash
./special_variables.sh Sujal Ubuntu
```

```bash
./command_line_arguments.sh Sujal Ubuntu
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand how Bash scripts accept input, process arguments and use special variables to perform automated tasks.

**Learning Linux and DevOps one script at a time. 🚀**

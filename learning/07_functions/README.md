# 07 - Functions in Bash

This directory contains my Bash scripting practice focused on functions, function arguments and return values.

Functions allow us to organize commands into reusable blocks of code, making scripts easier to maintain, understand and manage.

## Topics Covered

### 1. Basic Functions
- Defining functions.
- Calling functions.
- Reusing blocks of code.
- Organizing scripts using functions.

### 2. Function Arguments
- Passing arguments to functions.
- Accessing arguments using `$1`, `$2` and `$3`.
- Using multiple arguments.
- Creating reusable functions.

### 3. Return Values
- Returning exit status using `return`.
- Understanding return status `0` and non-zero values.
- Checking function execution status.
- Returning actual data using `echo`.
- Capturing function output using command substitution.

## Important Function Syntax

| Syntax | Description |
|---|---|
| `function_name() { }` | Defines a function. |
| `function_name` | Calls a function. |
| `$1`, `$2` | Accesses function arguments. |
| `return 0` | Returns successful status. |
| `return 1` | Returns an unsuccessful status. |
| `$?` | Stores the previous command's exit status. |
| `$(function_name)` | Captures function output. |

## Files

| File | Description |
|---|---|
| `basic_function.sh` | Defining and calling functions. |
| `function_arguments.sh` | Passing arguments to functions. |
| `return_values.sh` | Working with function return status and output. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./basic_function.sh
./function_arguments.sh
./return_values.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand how functions work in Bash and use them to create reusable, organized and maintainable scripts for Linux administration and DevOps automation.

---

**Learning Linux and DevOps one script at a time. 🚀**

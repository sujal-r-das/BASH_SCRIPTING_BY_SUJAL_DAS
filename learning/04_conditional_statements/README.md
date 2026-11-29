# 04 - Conditional Statements in Bash

This directory contains my Bash scripting practice focused on conditional statements.

Conditional statements allow scripts to make decisions and execute commands depending on whether specified conditions are true or false.

## Topics Covered

### 1. IF Statement
- Executes commands when a condition is true.
- Uses `if`, `then` and `fi`.

### 2. IF-ELSE Statement
- Executes one block when a condition is true.
- Executes another block when the condition is false.
- Uses `else`.

### 3. IF-ELIF-ELSE Statement
- Checks multiple conditions.
- Executes the first matching condition.
- Uses `elif` for additional conditions.

### 4. Nested IF Statement
- Places one `if` statement inside another.
- Useful for checking multiple dependent conditions.

### 5. CASE Statement
- Checks a variable against multiple patterns.
- Uses `case`, `in`, `)` and `esac`.
- Uses `;;` to end each case block.
- Uses `*` as the default pattern.

## Files

| File | Description |
|---|---|
| `if.sh` | Basic IF conditional statement. |
| `if_else.sh` | IF-ELSE conditional statement. |
| `if_elif_else.sh` | Multiple condition checking. |
| `nested_if.sh` | Nested conditional statements. |
| `case.sh` | CASE statement and pattern matching. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./if.sh
./if_else.sh
./if_elif_else.sh
./nested_if.sh
./case.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand how conditional statements work and use decision-making logic in Bash scripts for Linux administration and DevOps automation.

---

**Learning Linux and DevOps one script at a time. 🚀**

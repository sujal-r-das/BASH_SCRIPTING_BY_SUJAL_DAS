# 08 - String Operations in Bash

This directory contains my Bash scripting practice focused on string length, string slicing and string manipulation.

String operations allow us to work with text, extract information, replace values and modify strings within Bash scripts.

## Topics Covered

### 1. String Length
- Finding the length of a string.
- Using `${#variable}`.
- Storing string length in another variable.

### 2. String Slicing
- Extracting specific characters from a string.
- Using starting positions and length.
- Extracting characters from the end of a string.

### 3. String Manipulation
- Converting strings to uppercase and lowercase.
- Replacing specific words.
- Replacing all matching occurrences.
- Removing prefixes and suffixes.

## Important String Syntax

| Syntax | Description |
|---|---|
| `${#string}` | Returns string length. |
| `${string:start:length}` | Extracts a substring. |
| `${string^^}` | Converts string to uppercase. |
| `${string,,}` | Converts string to lowercase. |
| `${string/old/new}` | Replaces the first matching occurrence. |
| `${string//old/new}` | Replaces all matching occurrences. |
| `${string#pattern}` | Removes the shortest matching prefix. |
| `${string%pattern}` | Removes the shortest matching suffix. |

## Files

| File | Description |
|---|---|
| `string_length.sh` | Calculates string length. |
| `string_slicing.sh` | Extracts portions of strings. |
| `string_manipulation.sh` | Performs string modifications. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./string_length.sh
./string_slicing.sh
./string_manipulation.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand how to manipulate strings in Bash and apply these operations when processing filenames, logs, configuration values and other text used in Linux administration and DevOps automation.

---

**Learning Linux and DevOps one script at a time. 🚀**

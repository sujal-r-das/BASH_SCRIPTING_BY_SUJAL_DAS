# 06 - Arrays in Bash

This directory contains my Bash scripting practice focused on indexed arrays, associative arrays and array iteration.

Arrays allow multiple values to be stored in a single variable, making it easier to manage and process collections of data.

## Topics Covered

### 1. Indexed Arrays
- Declaring indexed arrays.
- Accessing elements using numerical indexes.
- Adding and modifying elements.
- Removing elements using `unset`.
- Finding the total number of elements.
- Accessing all array elements.

### 2. Associative Arrays
- Declaring associative arrays using `declare -A`.
- Storing values using named keys.
- Accessing elements using keys.
- Displaying all keys and values.
- Adding new key-value pairs.
- Finding the total number of elements.

### 3. Array Iteration
- Iterating through arrays using `for` loops.
- Accessing elements individually.
- Iterating using array indexes.
- Displaying array elements and their indexes.

## Important Array Syntax

| Syntax | Description |
|---|---|
| `array=(A B C)` | Declares an indexed array. |
| `${array[0]}` | Accesses the first element. |
| `${array[@]}` | Accesses all elements. |
| `${#array[@]}` | Returns the number of elements. |
| `${!array[@]}` | Returns array indexes or associative keys. |
| `array+=(D)` | Adds a new element. |
| `unset 'array[0]'` | Removes an element. |
| `declare -A array` | Declares an associative array. |

## Files

| File | Description |
|---|---|
| `indexed_arrays.sh` | Working with indexed arrays. |
| `associative_arrays.sh` | Working with key-value pairs. |
| `array_iteration.sh` | Iterating through array elements using loops. |

## Execution

Give execution permission:

```bash
chmod +x *.sh
```

Run individual scripts:

```bash
./indexed_arrays.sh
./associative_arrays.sh
./array_iteration.sh
```

## Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Editor: Nano / Vim
- Version Control: Git
- Platform: GitHub

## Learning Objective

Understand how arrays work in Bash and use them to store, access and process multiple values efficiently.

These concepts are useful for managing collections of users, services, files and server information in Linux administration and DevOps automation.

---

**Learning Linux and DevOps one script at a time. 🚀**

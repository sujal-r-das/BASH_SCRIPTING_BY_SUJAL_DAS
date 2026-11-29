# 01. User Management

Linux user administration scripts for creating, deleting, validating and managing user accounts.

## Scripts

| Script | Description |
|---|---|
| `create_user.sh` | Create a new Linux user |
| `delete_user.sh` | Delete a user and their home directory |
| `user_list.sh` | Display normal user accounts |
| `user_validation.sh` | Check whether a user exists |
| `user_info.sh` | Display user ID, groups and account details |
| `lock_user.sh` | Lock a user account |
| `unlock_user.sh` | Unlock a user account |
| `password_expiry.sh` | Display password expiry information |
| `bulk_user_creation.sh` | Create multiple users |

## Requirements
- Ubuntu Linux
- Bash
- Root or sudo privileges for administrative operations

## Execution

Give execute permission:

```bash
chmod +x *.sh
```

Run a script:

```bash
sudo ./create_user.sh
```

For scripts that do not require root:

```bash
./user_list.sh
./user_validation.sh
./user_info.sh
```

**Note:** These scripts modify Linux user accounts. Test them in a virtual machine or test environment before using them on production systems.

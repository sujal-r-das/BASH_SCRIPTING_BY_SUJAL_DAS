# 02. Group Management

Linux group administration scripts for creating, deleting and managing user groups.

## Scripts

| Script | Description |
|---|---|
| `create_group.sh` | Create a new Linux group |
| `delete_group.sh` | Delete an existing group |
| `group_iteration.sh` | Display all Linux groups |
| `add_user_to_group.sh` | Add a user to a supplementary group |
| `remove_user_from_group.sh` | Remove a user from a supplementary group |
| `group_members.sh` | Display supplementary group members |

## Commands Covered

- `groupadd` – Create a group
- `groupdel` – Delete a group
- `usermod -aG` – Add a user to a supplementary group
- `gpasswd -d` – Remove a user from a group
- `getent group` – Retrieve group information
- `id` – Display user and group IDs

## Requirements
- Ubuntu Linux
- Bash
- Root or sudo privileges for administrative operations

## Execution

```bash
chmod +x *.sh
sudo ./create_group.sh
```

Run non-administrative scripts:

```bash
./group_iteration.sh
./group_members.sh
```

**Note:** Test group modifications using test users and groups before applying them to production systems.

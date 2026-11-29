# 10. Package Management

Ubuntu package management scripts for installing, removing, updating and checking software packages.

## Scripts

| Script | Description |
|---|---|
| `install_package.sh` | Install a package using APT |
| `remove_package.sh` | Remove an installed package |
| `update_system.sh` | Update package lists and installed packages |
| `package_check.sh` | Check whether a package is installed |
| `installed_packages.sh` | Display installed packages |

## Commands Covered

- `apt install` – Install packages
- `apt remove` – Remove packages
- `apt update` – Update package lists
- `apt upgrade` – Upgrade installed packages
- `apt list --installed` – List installed packages
- `dpkg-query` – Query package information

## Requirements
- Ubuntu Linux
- Bash
- APT package manager
- Sudo privileges for package installation, removal and updates

## Execution

```bash
chmod +x *.sh

sudo ./install_package.sh
sudo ./remove_package.sh
sudo ./update_system.sh

./package_check.sh
./installed_packages.sh
```

## Important Notes

- `apt update` refreshes package information; it does not upgrade packages.
- `apt upgrade` upgrades installed packages.
- `apt remove` removes a package but generally keeps its configuration files.
- Review package names before installation or removal.
- Avoid interrupting system upgrades.

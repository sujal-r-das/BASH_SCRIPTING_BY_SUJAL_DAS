# 06. Networking

Linux networking scripts for checking connectivity, monitoring hosts, testing ports and viewing network configuration.

## Scripts

| Script | Description |
|---|---|
| `connectivity_check.sh` | Check connectivity to a host |
| `ping_monitor.sh` | Continuously monitor host availability |
| `port_check.sh` | Check whether a TCP port is reachable |
| `dns_lookup.sh` | Perform DNS lookup |
| `ip_information.sh` | Display IP and routing information |
| `network_interface.sh` | Display network interface details |

## Commands Covered

- `ping` – Test network connectivity
- `ip addr` – Display IP addresses
- `ip route` – Display routing information
- `ip link` – Display network interfaces
- `hostname` – Display hostname
- `dig` – Perform DNS lookup
- `nslookup` – Query DNS information
- `/dev/tcp` – Test TCP connections
- `timeout` – Limit command execution time

## Requirements
- Ubuntu Linux
- Bash
- `iproute2`
- `iputils-ping`
- `dnsutils` for DNS lookup

Install DNS utilities if required:

```bash
sudo apt update
sudo apt install dnsutils
```

## Execution

```bash
chmod +x *.sh

./connectivity_check.sh
./ping_monitor.sh
./port_check.sh
./dns_lookup.sh
./ip_information.sh
./network_interface.sh
```

**Note:** A failed ping does not always mean a host is offline; firewalls may block ICMP traffic. Port checks test TCP connectivity, not whether an application is functioning correctly.

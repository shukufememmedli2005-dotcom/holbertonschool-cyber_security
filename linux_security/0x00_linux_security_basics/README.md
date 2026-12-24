# Linux Security Basics

Inspecting and monitoring a Linux host from a defensive standpoint: who logged
in, what is listening, which services are exposed, and how to run a basic audit.

## Skills practised
- Reviewing login history and active network connections (`last`, `ss`, `netstat`)
- Managing the firewall (`ufw`, `iptables`)
- Auditing a system with **Lynis** and capturing traffic with `tcpdump`
- Basic host scanning with `nmap`

## Scripts
| File | What it does |
| --- | --- |
| `0-login.sh` | Last 5 login sessions with dates |
| `1-active-connections.sh` | List active TCP socket connections |
| `2-incoming_connections.sh` | Allow incoming TCP traffic on port 80 (ufw) |
| `3-firewall_rules.sh` | List firewall rules verbosely |
| `4-network_services.sh` | List listening services and their ports |
| `5-audit_system.sh` | Run a Lynis system audit |
| `6-capture_analyze.sh` | Capture 5 packets with tcpdump |
| `7-scan.sh` | Scan a host with nmap |

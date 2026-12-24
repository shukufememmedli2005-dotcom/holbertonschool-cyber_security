# Network Security: Protocols and Servers

This module focuses on identifying and interacting with common network services
and protocols to understand their functionality and security implications.

## Learning objectives
- **File sharing:** NFS and SMB — purpose and cross-platform file sharing
- **Communication & management:** SMTP (mail) and SNMP (device monitoring and what it exposes)
- **Remote access:** SSH vs legacy Telnet; risks of RDP
- **Security concepts:** port numbers, cleartext vs encrypted protocols, patching

## Scripts
Each script is exactly two lines (`#!/bin/bash` + one command using `$1` as the
target) and covers one task: inspecting iptables rules, auditing `sshd_config`,
world-writable directory hardening, Lynis audit, NFS/SNMP/SMTP enumeration, a
cipher scan, and a basic default-drop firewall policy.

## Requirements
- Environment: Kali Linux
- All files exactly 2 lines long, Betty style

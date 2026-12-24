# Holberton School — Cybersecurity

Hands-on offensive and defensive security labs completed during the
Cybersecurity specialization at Holberton School Azerbaijan. Each module is a
self-contained set of tasks covering reconnaissance, exploitation, privilege
escalation, Active Directory attacks, and basic incident response, practised
mostly on Kali Linux against lab targets.

> ⚠️ All work here was done in isolated, authorised lab environments for
> educational purposes only. The techniques are meant for defensive
> understanding and authorised penetration testing — never against systems you
> do not own or have permission to test.

## Modules

| Module | Topics | Key tools |
| --- | --- | --- |
| [`cybersecurity_basics/`](cybersecurity_basics) | Intro, forensic methodology, cryptography & password cracking | `sha256sum`, `openssl`, `john`, `hashcat` |
| [`linux_security/`](linux_security) | Host hardening, SUID/SGID, SELinux & AppArmor, protocols, buffer overflow | `nmap`, `lynis`, `iptables`, `semanage` |
| [`network_security/`](network_security) | Passive & active recon, host discovery, port scanning, traffic analysis | `whois`, `dig`, `nmap`, `wireshark` |
| [`web_application_security/`](web_application_security) | OWASP Top 10, SQL/NoSQL injection, IDOR, upload & command injection, log triage | Burp Suite, `curl`, `sqlmap` |
| [`Active_directory/`](Active_directory) | AD enumeration, LDAP, BloodHound attack paths, PowerView, Kerberoasting / AS-REP | BloodHound, PowerView, `ldapsearch` |
| [`privilege_escalation_security_shells/`](privilege_escalation_security_shells) | Shell escapes, Linux privesc (cron, SUID) | manual enumeration |
| [`privilege_escalation_security_win/`](privilege_escalation_security_win) | Windows privesc via unattend files, SAM/SYSTEM backups | PowerShell, Python |
| [`persistence_in_windows/`](persistence_in_windows) | Startup, registry autorun, services, scheduled tasks | PowerShell |
| [`re_fundamentals/`](re_fundamentals) | ELF layout, static analysis basics | `readelf`, `objdump` |

## Highlighted work

- **[Windows privilege escalation tool](privilege_escalation_security_win/windows_privsec/extract_password.py)** —
  a Python tool that locates leftover unattended-install answer files, decodes
  the stored Administrator password (trying several encoding strategies),
  auto-detects the built-in admin account by its `-500` SID, and uses the
  recovered credentials to read a flag. No credentials are hardcoded.
- **[Web incident response](web_application_security/0x0b_web_application_fast_incident_response)** —
  Bash one-liners that parse access logs to find the top attacking IP, the
  targeted endpoint, the request volume, and the tool used.
- **[Linux heap editor](linux_security/0x04_buffer_overflow/read_write_heap.py)** —
  reads and rewrites a string in a running process's heap via `/proc/<pid>/mem`.

## Repository notes

- Flag files (`*-flag.txt`) are the answers submitted to the Holberton
  checker. Where a module is just flags, see `writeups/` for the method used to
  obtain them.
- Scripts follow the per-module constraints set by the checker (e.g. "exactly
  one line long"), so some are intentionally terse.

## Author

**Shukufe Mammadli** — Cybersecurity student, Holberton School Azerbaijan.

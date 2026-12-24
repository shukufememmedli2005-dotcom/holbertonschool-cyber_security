# Passive Reconnaissance

Gathering information about a target without directly interacting with it, using
public records and DNS. Passive recon leaves no trace on the target.

## Skills practised
- WHOIS lookups and formatting the output to CSV
- DNS record enumeration: A, MX, TXT, and `dig ... any`
- Subdomain discovery with **subfinder**

## Scripts
| File | What it does |
| --- | --- |
| `0-whois.sh` | WHOIS scan, registrant/admin/tech fields to CSV |
| `1-a_record.sh` / `2-mx_record.sh` / `3-txt_record.sh` | Query A / MX / TXT records |
| `4-dig_all.sh` | Retrieve all records with dig |
| `5-subfinder.sh` | Enumerate subdomains of a domain |

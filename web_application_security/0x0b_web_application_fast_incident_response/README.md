# Web Application — Fast Incident Response

A defensive module: triaging a web server access log after an attack to answer
the key questions quickly with shell one-liners.

## Scripts
| File | Question answered |
| --- | --- |
| `0-attack_ip.sh` | Which IP sent the most requests (the attacker)? |
| `1-endpoint.sh` | Which endpoint was targeted most? |
| `2-count_attack.sh` | How many requests did the attacker send? |
| `3-library.sh` | Which tool/library (User-Agent) did the attacker use? |

## Skills practised
Log parsing and triage with `awk`, `sort`, `uniq -c` — the day-to-day work of a
SOC/blue-team analyst.

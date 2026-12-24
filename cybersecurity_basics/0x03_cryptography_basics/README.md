# Cryptography Basics

Hashing fundamentals and offline password cracking. The scripts compute hashes
with common algorithms and then recover weak passwords from them using
dictionary attacks.

## Skills practised
- Hashing with SHA-1, SHA-256, MD5 and salted SHA-512 (`sha*sum`, `openssl`)
- Cracking MD5 / NTLM / SHA-256 hashes with **John the Ripper** against `rockyou.txt`
- Dictionary and combination attacks with **hashcat**

## Scripts
| File | What it does |
| --- | --- |
| `0-sha1.sh` / `1-sha256.sh` / `2-md5.sh` | Hash input with the named algorithm |
| `3-password_hash.sh` | Salt and hash a password with SHA-512 |
| `4-wordlist_john.sh` / `5-windows_john.sh` / `6-crack_john.sh` | Crack Raw-MD5 / NT / Raw-SHA256 hashes with John |
| `7-crack_hashcat.sh` / `8-combination_hashcat.sh` / `9-attack_hashcat.sh` | Dictionary and combinator attacks with hashcat |

> Cracking was performed only on hashes provided by the lab.

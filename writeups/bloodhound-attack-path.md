# Active Directory — BloodHound Attack Path

**Module:** Active_directory/0x04-AD_BloudHound
**Date:** <fill in>
**Environment:** <lab domain / VM>

> This is a starter template pre-filled with the shape of the BloodHound lab.
> Replace the placeholders with your own commands, screenshots and findings,
> and redact real flag values before publishing.

## Goal
Collect Active Directory data with BloodHound and read the graph to find the
shortest path from a low-privileged account to Domain Admin.

## Tools
SharpHound (collector), BloodHound (GUI), PowerShell.

## Steps
1. **Collection** — run the ingestor on a domain-joined host:
   ```
   <SharpHound command you used>
   ```
2. **Import & query** — load the data into BloodHound and run the pre-built
   queries (Shortest Paths to Domain Admins, Kerberoastable users, AS-REP
   roastable users).
3. **Abuse the path** — describe each edge you abused (e.g. GenericAll,
   Kerberoast a service account, AS-REP roast, then DCSync).
4. **Flags** — note which step produced each flag. *(Redact values.)*

## Why it worked
<e.g. an over-privileged ACL / a service account with a weak password / an
account without Kerberos pre-auth.>

## How to fix it / detect it
- Tighten ACLs flagged by BloodHound; remove unnecessary `GenericAll`/`WriteDacl`.
- Strong, long passwords on service accounts; gMSA where possible.
- Require Kerberos pre-auth; monitor for AS-REP/Kerberoast request patterns.

## What I learned
<your takeaways>

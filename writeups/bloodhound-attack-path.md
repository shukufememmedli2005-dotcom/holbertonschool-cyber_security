# Active Directory Attack Paths with BloodHound

**Module:** `Active_directory/0x04-AD_BloudHound`
**Type:** methodology write-up (the approach I used in the lab; specific host
names and flag values are redacted)

BloodHound turns an Active Directory domain into a graph and lets you ask it
"what is the shortest path from the account I control to Domain Admin?" Instead
of guessing, you follow edges the graph already proved exist. This write-up is
how I work a domain with it, start to finish.

## 1. Collect the data
A collector (SharpHound) enumerates the domain over LDAP and SMB — users,
groups, computers, sessions, ACLs and trusts — and drops JSON that BloodHound
ingests:
```
# from a domain-joined context
SharpHound.exe -c All
```
`-c All` gathers every collection method. In a stealthier engagement you'd
narrow that and watch your session count.

## 2. Import and orient
Load the JSON into the BloodHound GUI, then start from the built-in queries:
- **Find all Domain Admins** — the target set.
- **Shortest Paths to Domain Admins** — the headline graph.
- **Find Principals with DCSync Rights**, **Kerberoastable users**,
  **AS-REP Roastable users** — the usual shortcuts.

## 3. Read the edges (the actual attacks)
Each edge type is a technique. The ones that come up most:

| Edge | What it means | How you abuse it |
| --- | --- | --- |
| `MemberOf` | group membership | inherit the group's rights |
| `GenericAll` / `WriteDacl` / `Owns` | full control over an object | reset its password, or grant yourself rights |
| `AddMember` | can edit a group | add yourself to a privileged group |
| `ForceChangePassword` | can reset a user | take over that account |
| `CanRDP` / `AdminTo` | access to a machine | land a session, harvest creds |

**Kerberoasting** — a user with an SPN lets any domain user request a service
ticket encrypted with that account's password hash; crack it offline.
**AS-REP roasting** — an account with "Do not require Kerberos pre-auth" hands
out a crackable blob without any credentials at all.
**DCSync** — an account with replication rights can ask a DC to replicate
password hashes (including `krbtgt`), which is effectively full domain
compromise.

## 4. Walk the path
A typical chain the graph reveals: start as a low-priv user → `GenericAll` on a
service account → Kerberoast or reset it → that account is `AdminTo` a server →
dump cached credentials → those belong to a user with DCSync → replicate the
domain. Each hop is one edge BloodHound already drew.

## Why it works
Active Directory accumulates **transitive privilege**: small, reasonable-looking
grants (a helpdesk group here, a service account there) chain into a path to
full control that no single admin ever intended or can see by eye. BloodHound
makes the chain visible.

## How defenders use the same graph
- Run BloodHound yourself and cut the edges on the shortest paths first —
  remove stale `GenericAll`/`WriteDacl`, tier your admin accounts.
- Strong, long passwords (or gMSA) on service accounts to kill Kerberoasting;
  require Kerberos pre-auth to kill AS-REP roasting.
- Tightly control and monitor replication (DCSync) rights.

## What I learned
The mindset shift was going from "try things" to "ask the graph." Once the data
is in, the attack path is a reading exercise — and the same graph is the fastest
way for a blue team to find what to fix first.

> Done in an authorised lab. **TODO (me):** drop in a screenshot of my own
> shortest-path graph and the specific edges I abused before featuring this.

# Active Directory — BloodHound Attack Path Analysis

Using **BloodHound** to collect and graph AD relationships, then reading the
graph to find the shortest path to domain compromise.

## Skills practised
- Collecting data with a BloodHound ingestor (SharpHound)
- Analysing attack paths: GenericAll abuse, Kerberoasting, AS-REP roasting
- Identifying DCSync rights leading to domain compromise
- Spotting SYSVOL/SMB share leaks

Each `*-flag.txt` corresponds to one step along the attack path.

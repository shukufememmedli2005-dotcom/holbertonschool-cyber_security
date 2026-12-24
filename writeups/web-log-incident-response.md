# Fast Incident Response: Finding the Attacker in Web Logs

**Module:** `web_application_security/0x0b_web_application_fast_incident_response`
**Environment:** Holberton web security lab (provided access log)

## The scenario
After a suspected attack on a web server, you're handed the access log and need
to answer the obvious questions *fast*: who did it, what did they hit, how hard,
and with what. No SIEM, just a shell. I solved each question with a one-line
pipeline so it's repeatable on any Apache/Nginx-style combined log.

## The toolkit
Everything is `awk` + `sort` + `uniq -c`, which is still how a lot of
first-pass log triage actually gets done.

**Who attacked (top source IP):**
```bash
awk '{print $1}' logs.txt | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2}'
```
Field 1 of a combined log is the client IP; counting and sorting descending
puts the noisiest host on top.

**What they targeted (most-requested endpoint):**
```bash
awk '{print $7}' logs.txt | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2}'
```

**How hard (request count from that IP):** same idea, keep the count instead of
the value.

**What they used (their User-Agent):**
```bash
ATTACKER_IP=$(awk '{print $1}' logs.txt | sort | uniq -c | sort -nr | head -n1 | awk '{print $2}')
grep "^$ATTACKER_IP" logs.txt | awk -F\" '{print $6}' | sort | uniq -c | sort -nr | head -n1
```
I pull the attacker's IP first, then look only at *their* lines and split on the
quote character to isolate the User-Agent field.

## Example run
On a sample log with three hits from `10.0.0.9` using `sqlmap/1.7` against
`/login`, the scripts return: attacker `10.0.0.9`, endpoint `/login`, count `3`,
tool `sqlmap/1.7` — exactly the triage summary you'd hand to whoever's running
the incident. (Values here are illustrative.)

## What I learned
- You can get 80% of the "what happened" answer from four pipelines before
  touching a heavier tool.
- Pulling the attacker IP into a variable and filtering to their lines keeps the
  later questions honest — you're describing one actor, not the whole log.

## Turning it into prevention
- Rate-limit and add a WAF rule for obvious scanner User-Agents like `sqlmap`.
- Centralise logs so this triage isn't a race against log rotation.

# SQL & NoSQL Injection

Finding and exploiting SQL and NoSQL injection in a lab web application
**without** using sqlmap, then understanding how to prevent it.

## Learning objectives
- What SQL injection is and how NoSQL (MongoDB) injection differs
- UNION-based and blind SQL injection
- Prevention: parameterized queries, input validation, ORMs, escaping

## Approach
1. Probe parameters with a single quote `'` and a boolean such as `' OR '1'='1`.
2. Watch the response for errors or changed data to confirm the injectable field.
3. Extract database information, then record the flag for each task.

## Requirements
- Target: `cyber_websec_0x01` (via VPN); sqlmap not allowed
- Scripts exactly one line long

> `*-flag.txt` files are the submitted answers. See repo `writeups/` for the
> full method.

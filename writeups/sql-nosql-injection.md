# SQL & NoSQL Injection (without sqlmap)

**Module:** `web_application_security/0x03_sql_nosql_injection`
**Environment:** Holberton web lab target `cyber_websec_0x01` (over VPN)
**Constraint:** sqlmap was not allowed — everything by hand.

## Goal
Find which parameters in the app are injectable, confirm the flaw manually,
and then extract data — first against a SQL backend, then against a MongoDB
(NoSQL) endpoint.

## Finding the injectable parameter
I walked the app looking for anywhere user input reaches the database —
product listings, profile pages, search. For each candidate I tried:
- a single quote `'` to provoke a SQL error or a broken page, and
- a boolean like `' OR '1'='1` to see if the result set changed.

A parameter that errors on `'` but behaves differently with the boolean is the
tell. I recorded the vulnerable parameter name for the first task in
`0-vuln.txt`.

## SQL extraction
Once I had an injectable parameter I used classic manual techniques:
- **Boolean/blind** — ask true/false questions and read the answer from whether
  the page changes.
- **UNION** — line up the column count and data types, then select from
  `information_schema` to enumerate tables and columns before pulling values.

## NoSQL (MongoDB) injection
The NoSQL endpoint (`/api/a3/nosql_injection/market_values`, recorded in
`5-vuln.txt`) behaves differently: instead of breaking query *syntax* you abuse
query *operators*. Sending an operator object such as `{"$ne": null}` or
`{"$gt": ""}` where the app expects a plain string makes the filter always true
and dumps records it shouldn't.

## Why it works / how to fix it
- **Root cause:** user input is concatenated into a query (SQL) or passed
  straight into a filter document (Mongo) instead of being treated as data.
- **Fix:** parameterised queries / prepared statements for SQL; strict type
  validation for Mongo so a string field can never arrive as an operator
  object; least-privilege DB accounts; and an allow-list on input.

## What I learned
Doing it without sqlmap forced me to actually understand *why* each payload
works — the column-count dance for UNION, and that NoSQL injection is about
operator abuse, not quote-breaking. That mental model sticks in a way that
running a tool never did.

> `*-flag.txt` in the module are the submitted answers; values redacted here.
> **TODO (me):** paste the exact UNION payload I used and one screenshot per
> step before publishing this publicly.

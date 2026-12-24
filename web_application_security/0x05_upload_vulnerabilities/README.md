# File Upload Vulnerabilities

Bypassing upload filters to get a malicious file served/executed by the
application.

## Skills practised
- Understanding content-type, extension and magic-byte validation
- Crafting a polyglot file: a valid PNG header followed by a PHP payload
  (`<?php readfile('FLAG_4.txt'); ?>`) with a `...php%00.png` style name to
  defeat naive extension checks
- Reasoning about why server-side validation and a non-executable upload
  directory are the real fixes

> Demonstrated only against the lab target `test-s3.web0x05.hbtn`.
